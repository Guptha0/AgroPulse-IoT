package com.greenhouse.iot.greenhouse_iot

import android.Manifest
import android.annotation.SuppressLint
import android.app.Activity
import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.bluetooth.BluetoothGatt
import android.bluetooth.BluetoothGattCallback
import android.bluetooth.BluetoothGattCharacteristic
import android.bluetooth.BluetoothGattDescriptor
import android.bluetooth.BluetoothManager
import android.bluetooth.BluetoothProfile
import android.bluetooth.BluetoothSocket
import android.bluetooth.le.ScanCallback
import android.bluetooth.le.ScanResult
import android.bluetooth.le.ScanSettings
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.location.LocationManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import androidx.core.location.LocationManagerCompat
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream
import java.nio.charset.StandardCharsets
import java.util.UUID
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicInteger

/**
 * Native Android Bluetooth Classic (RFCOMM SPP for HC-05 / HC-06 at 9600 baud)
 * and BLE GATT UART bridge (Nordic UART Service & HM-10 FFE0/FFE1 for ESP32).
 */
class BluetoothSerialBridge(
    private val activity: Activity
) : MethodChannel.MethodCallHandler, EventChannel.StreamHandler {

    companion object {
        const val METHOD_CHANNEL = "com.greenhouse.iot/bluetooth_serial"
        const val EVENT_CHANNEL = "com.greenhouse.iot/bluetooth_events"

        private const val REQ_PERMISSIONS = 4101
        private const val REQ_ENABLE_BLUETOOTH = 4102
        private const val DISCOVERY_TIMEOUT_MS = 12_000L

        private val SPP_UUID: UUID =
            UUID.fromString("00001101-0000-1000-8000-00805F9B34FB")

        // Nordic UART Service (ESP32 BLE UART standard)
        private val NUS_SERVICE_UUID: UUID =
            UUID.fromString("6E400001-B5A3-F393-E0A9-E50E24DCCA9E")
        private val NUS_RX_CHAR_UUID: UUID =
            UUID.fromString("6E400002-B5A3-F393-E0A9-E50E24DCCA9E")
        private val NUS_TX_CHAR_UUID: UUID =
            UUID.fromString("6E400003-B5A3-F393-E0A9-E50E24DCCA9E")

        // HM-10 / JDY-08 / ESP32 Simple UART Service
        private val HM10_SERVICE_UUID: UUID =
            UUID.fromString("0000FFE0-0000-1000-8000-00805F9B34FB")
        private val HM10_CHAR_UUID: UUID =
            UUID.fromString("0000FFE1-0000-1000-8000-00805F9B34FB")

        private val CCCD_UUID: UUID =
            UUID.fromString("00002902-0000-1000-8000-00805F9B34FB")
    }

    private val appContext: Context = activity.applicationContext
    private val mainHandler = Handler(Looper.getMainLooper())
    // Dedicated reader and writer executors prevent RFCOMM input.read() from starving writes.
    private val readExecutor = Executors.newSingleThreadExecutor()
    private val writeExecutor = Executors.newSingleThreadExecutor()
    private val stateLock = Any()
    private val writeLock = Any()
    private val connectionGeneration = AtomicInteger(0)

    private val bluetoothManager: BluetoothManager? =
        appContext.getSystemService(Context.BLUETOOTH_SERVICE) as? BluetoothManager
    private val bluetoothAdapter: BluetoothAdapter? = bluetoothManager?.adapter

    @Volatile
    private var eventSink: EventChannel.EventSink? = null
    private var pendingPermissionResult: MethodChannel.Result? = null
    private var pendingEnableBtResult: MethodChannel.Result? = null

    @Volatile
    private var classicSocket: BluetoothSocket? = null
    @Volatile
    private var pendingClassicSocket: BluetoothSocket? = null
    @Volatile
    private var classicInput: InputStream? = null
    @Volatile
    private var classicOutput: OutputStream? = null
    private val readingActive = AtomicBoolean(false)

    @Volatile
    private var activeGatt: BluetoothGatt? = null
    @Volatile
    private var bleWriteChar: BluetoothGattCharacteristic? = null
    @Volatile
    private var bleNegotiatedMtu: Int = 23
    @Volatile
    private var bleWriteLatch: java.util.concurrent.CountDownLatch? = null
    @Volatile
    private var bleLastWriteStatus: Int = BluetoothGatt.GATT_FAILURE
    @Volatile
    private var bleDiscoveryStarted: Boolean = false
    @Volatile
    private var bleConnectionEmitted: Boolean = false
    private var bleMtuFallbackRunnable: Runnable? = null

    @Volatile
    private var activeAddress: String? = null
    @Volatile
    private var activeName: String? = null
    @Volatile
    private var activeTransport: String = "classic"
    private var receiverRegistered = false
    @Volatile
    private var bleScanActive = false

    private val discoveryStopRunnable = Runnable { stopDiscoveryInternal() }

    private val bluetoothReceiver = object : BroadcastReceiver() {
        @SuppressLint("MissingPermission")
        override fun onReceive(context: Context, intent: Intent) {
            when (intent.action) {
                BluetoothDevice.ACTION_FOUND -> {
                    if (!hasRequiredPermissions()) return
                    val device: BluetoothDevice? = getParcelableDevice(intent)
                    val rssi = intent.getShortExtra(BluetoothDevice.EXTRA_RSSI, Short.MIN_VALUE).toInt()
                    if (device != null && !device.address.isNullOrEmpty()) {
                        emitDeviceFound(
                            device = device,
                            transport = "classic",
                            rssi = if (rssi == Short.MIN_VALUE.toInt()) null else rssi
                        )
                    }
                }

                BluetoothAdapter.ACTION_DISCOVERY_FINISHED -> {
                    if (!bleScanActive) {
                        emitEvent(mapOf("type" to "discoveryState", "scanning" to false))
                    }
                }

                BluetoothDevice.ACTION_ACL_DISCONNECTED -> {
                    val device: BluetoothDevice? = getParcelableDevice(intent)
                    if (device != null && device.address == activeAddress && activeTransport == "classic") {
                        disconnectInternal(reason = "Bluetooth link closed by remote controller")
                    }
                }
            }
        }
    }

    private val bleScanCallback = object : ScanCallback() {
        @SuppressLint("MissingPermission")
        override fun onScanResult(callbackType: Int, result: ScanResult) {
            if (!hasRequiredPermissions()) return
            val device = result.device ?: return
            val advertisedName = result.scanRecord?.deviceName?.takeIf { it.isNotBlank() }
            emitDeviceFound(
                device = device,
                transport = "ble",
                rssi = result.rssi,
                overrideName = advertisedName
            )
        }

        override fun onScanFailed(errorCode: Int) {
            bleScanActive = false
            emitEvent(
                mapOf(
                    "type" to "discoveryState",
                    "scanning" to false,
                    "error" to "BLE scan failed (code $errorCode)"
                )
            )
        }
    }

    private val gattCallback = object : BluetoothGattCallback() {
        @SuppressLint("MissingPermission")
        override fun onConnectionStateChange(gatt: BluetoothGatt, status: Int, newState: Int) {
            if (gatt != activeGatt) return
            if (status != BluetoothGatt.GATT_SUCCESS && newState == BluetoothProfile.STATE_DISCONNECTED) {
                disconnectInternal(reason = "BLE GATT disconnected (status $status)")
                return
            }

            if (newState == BluetoothProfile.STATE_CONNECTED) {
                bleDiscoveryStarted = false
                bleConnectionEmitted = false
                val requestedMtu = gatt.requestMtu(247)
                if (!requestedMtu) {
                    bleDiscoveryStarted = true
                    gatt.discoverServices()
                } else {
                    val fallback = Runnable {
                        if (!bleDiscoveryStarted && activeGatt == gatt) {
                            bleDiscoveryStarted = true
                            gatt.discoverServices()
                        }
                    }
                    bleMtuFallbackRunnable = fallback
                    mainHandler.postDelayed(fallback, 1200L)
                }
            } else if (newState == BluetoothProfile.STATE_DISCONNECTED) {
                disconnectInternal(reason = "BLE device disconnected")
            }
        }

        @SuppressLint("MissingPermission")
        override fun onMtuChanged(gatt: BluetoothGatt, mtu: Int, status: Int) {
            if (gatt != activeGatt) return
            bleMtuFallbackRunnable?.let { mainHandler.removeCallbacks(it) }
            bleMtuFallbackRunnable = null
            if (status == BluetoothGatt.GATT_SUCCESS && mtu > 23) {
                bleNegotiatedMtu = mtu
            }
            if (!bleDiscoveryStarted && activeGatt == gatt) {
                bleDiscoveryStarted = true
                gatt.discoverServices()
            }
        }

        @SuppressLint("MissingPermission")
        override fun onServicesDiscovered(gatt: BluetoothGatt, status: Int) {
            if (gatt != activeGatt) return
            if (status != BluetoothGatt.GATT_SUCCESS) {
                disconnectInternal(reason = "Failed to discover BLE UART services (status $status)")
                return
            }

            val nusService = gatt.getService(NUS_SERVICE_UUID)
            val hm10Service = gatt.getService(HM10_SERVICE_UUID)

            val notifyChar: BluetoothGattCharacteristic?
            val writeChar: BluetoothGattCharacteristic?

            if (nusService != null) {
                notifyChar = nusService.getCharacteristic(NUS_TX_CHAR_UUID)
                writeChar = nusService.getCharacteristic(NUS_RX_CHAR_UUID)
            } else if (hm10Service != null) {
                val hm10Char = hm10Service.getCharacteristic(HM10_CHAR_UUID)
                notifyChar = hm10Char
                writeChar = hm10Char
            } else {
                notifyChar = null
                writeChar = null
            }

            if (notifyChar == null || writeChar == null) {
                disconnectInternal(
                    reason = "No compatible BLE UART service (NUS or FFE0) found on device"
                )
                return
            }

            bleWriteChar = writeChar
            gatt.setCharacteristicNotification(notifyChar, true)
            val descriptor = notifyChar.getDescriptor(CCCD_UUID)
            if (descriptor != null) {
                val started = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                    gatt.writeDescriptor(
                        descriptor,
                        BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                    ) == BluetoothGatt.GATT_SUCCESS
                } else {
                    @Suppress("DEPRECATION")
                    descriptor.value = BluetoothGattDescriptor.ENABLE_NOTIFICATION_VALUE
                    @Suppress("DEPRECATION")
                    gatt.writeDescriptor(descriptor)
                }
                if (!started) {
                    emitBleConnectedIfNeeded(gatt)
                }
            } else {
                emitBleConnectedIfNeeded(gatt)
            }
        }

        override fun onDescriptorWrite(
            gatt: BluetoothGatt,
            descriptor: BluetoothGattDescriptor,
            status: Int
        ) {
            if (gatt != activeGatt) return
            if (descriptor.uuid == CCCD_UUID) {
                if (status != BluetoothGatt.GATT_SUCCESS) {
                    disconnectInternal(reason = "Failed to enable BLE UART notifications (status $status)")
                    return
                }
                emitBleConnectedIfNeeded(gatt)
            }
        }

        @Deprecated("Deprecated in API 33")
        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic
        ) {
            if (gatt != activeGatt) return
            @Suppress("DEPRECATION")
            val payload = characteristic.value ?: return
            emitDataChunk(payload)
        }

        override fun onCharacteristicChanged(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            value: ByteArray
        ) {
            if (gatt != activeGatt) return
            emitDataChunk(value)
        }

        override fun onReadRemoteRssi(gatt: BluetoothGatt, rssi: Int, status: Int) {
            if (gatt != activeGatt) return
            if (status == BluetoothGatt.GATT_SUCCESS) {
                emitEvent(mapOf("type" to "rssi", "rssi" to rssi))
            }
        }

        override fun onCharacteristicWrite(
            gatt: BluetoothGatt,
            characteristic: BluetoothGattCharacteristic,
            status: Int
        ) {
            if (gatt != activeGatt) return
            bleLastWriteStatus = status
            bleWriteLatch?.countDown()
        }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
        registerReceiverIfNeeded()
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "isBluetoothSupported" -> result.success(bluetoothAdapter != null)
            "isBluetoothEnabled" -> result.success(bluetoothAdapter?.isEnabled == true)
            "checkAndRequestPermissions" -> handleCheckAndRequestPermissions(result)
            "requestEnableBluetooth" -> handleRequestEnableBluetooth(result)
            "getPairedDevices" -> handleGetPairedDevices(result)
            "startDiscovery" -> handleStartDiscovery(result)
            "stopDiscovery" -> {
                stopDiscoveryInternal()
                result.success(true)
            }
            "connect" -> {
                val address = call.argument<String>("address")
                val transport = call.argument<String>("transport") ?: "classic"
                val baudRate = call.argument<Int>("baudRate") ?: 9600
                if (address.isNullOrBlank()) {
                    result.error("INVALID_ARGS", "Bluetooth device address is required", null)
                } else {
                    handleConnect(address, transport, baudRate, result)
                }
            }
            "disconnect" -> {
                disconnectInternal(reason = "Disconnected by user")
                result.success(true)
            }
            "write" -> {
                val data = call.argument<String>("data")
                if (data == null) {
                    result.error("INVALID_ARGS", "Payload string is required", null)
                } else {
                    handleWrite(data, result)
                }
            }
            "readRssi" -> handleReadRssi(result)
            else -> result.notImplemented()
        }
    }

    fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ): Boolean {
        if (requestCode != REQ_PERMISSIONS) return false
        val pending = pendingPermissionResult ?: return true
        pendingPermissionResult = null

        val missing = mutableListOf<String>()
        var permanentlyDenied = false

        if (permissions.isEmpty() || grantResults.isEmpty()) {
            for (perm in requiredPermissions()) {
                if (ContextCompat.checkSelfPermission(appContext, perm) != PackageManager.PERMISSION_GRANTED) {
                    missing.add(perm)
                }
            }
        } else {
            for (i in permissions.indices) {
                val perm = permissions[i]
                val granted = i < grantResults.size && grantResults[i] == PackageManager.PERMISSION_GRANTED
                if (!granted) {
                    missing.add(perm)
                    if (!ActivityCompat.shouldShowRequestPermissionRationale(activity, perm)) {
                        permanentlyDenied = true
                    }
                }
            }
        }

        val allGranted = missing.isEmpty() && hasRequiredPermissions()
        pending.success(
            mapOf(
                "granted" to allGranted,
                "missing" to missing,
                "permanentlyDenied" to permanentlyDenied
            )
        )
        return true
    }

    fun onActivityResult(requestCode: Int, resultCode: Int): Boolean {
        if (requestCode != REQ_ENABLE_BLUETOOTH) return false
        val pending = pendingEnableBtResult ?: return true
        pendingEnableBtResult = null
        pending.success(resultCode == Activity.RESULT_OK || bluetoothAdapter?.isEnabled == true)
        return true
    }

    fun dispose() {
        connectionGeneration.incrementAndGet()
        pendingPermissionResult = null
        pendingEnableBtResult = null
        stopDiscoveryInternal()
        disconnectInternal(reason = null)
        unregisterReceiverIfNeeded()
        readExecutor.shutdownNow()
        writeExecutor.shutdownNow()
    }

    private fun requiredPermissions(): Array<String> {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            arrayOf(
                Manifest.permission.BLUETOOTH_SCAN,
                Manifest.permission.BLUETOOTH_CONNECT
            )
        } else {
            arrayOf(
                Manifest.permission.ACCESS_FINE_LOCATION
            )
        }
    }

    private fun hasRequiredPermissions(): Boolean {
        return requiredPermissions().all { perm ->
            ContextCompat.checkSelfPermission(appContext, perm) == PackageManager.PERMISSION_GRANTED
        }
    }

    private fun isLocationServicesEnabled(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) return true
        val lm = appContext.getSystemService(Context.LOCATION_SERVICE) as? LocationManager
            ?: return false
        return try {
            LocationManagerCompat.isLocationEnabled(lm)
        } catch (_: Exception) {
            false
        }
    }

    private fun handleCheckAndRequestPermissions(result: MethodChannel.Result) {
        val missing = requiredPermissions().filter { perm ->
            ContextCompat.checkSelfPermission(appContext, perm) != PackageManager.PERMISSION_GRANTED
        }
        if (missing.isEmpty()) {
            result.success(
                mapOf(
                    "granted" to true,
                    "missing" to emptyList<String>(),
                    "permanentlyDenied" to false
                )
            )
            return
        }

        if (pendingPermissionResult != null) {
            result.error("PERMISSION_IN_PROGRESS", "Permission request already pending", null)
            return
        }

        pendingPermissionResult = result
        ActivityCompat.requestPermissions(activity, missing.toTypedArray(), REQ_PERMISSIONS)
    }

    @SuppressLint("MissingPermission")
    private fun handleRequestEnableBluetooth(result: MethodChannel.Result) {
        val adapter = bluetoothAdapter
        if (adapter == null) {
            result.error("NO_BLUETOOTH", "This device does not support Bluetooth", null)
            return
        }
        if (adapter.isEnabled) {
            result.success(true)
            return
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S && !hasRequiredPermissions()) {
            result.error("PERMISSION_DENIED", "Grant BLUETOOTH_CONNECT permission first", null)
            return
        }
        if (pendingEnableBtResult != null) {
            result.error("REQUEST_IN_PROGRESS", "Enable Bluetooth prompt already visible", null)
            return
        }
        pendingEnableBtResult = result
        val intent = Intent(BluetoothAdapter.ACTION_REQUEST_ENABLE)
        try {
            activity.startActivityForResult(intent, REQ_ENABLE_BLUETOOTH)
        } catch (e: Exception) {
            pendingEnableBtResult = null
            result.error(
                "ENABLE_BT_UNAVAILABLE",
                "Could not open system Bluetooth dialog: ${e.message ?: "unavailable"}",
                null
            )
        }
    }

    @SuppressLint("MissingPermission")
    private fun handleGetPairedDevices(result: MethodChannel.Result) {
        val adapter = bluetoothAdapter
        if (adapter == null) {
            result.success(emptyList<Map<String, Any?>>())
            return
        }
        if (!hasRequiredPermissions()) {
            result.error("PERMISSION_DENIED", "Bluetooth permissions are required", null)
            return
        }

        val devices = adapter.bondedDevices.orEmpty().map { device ->
            val devName = device.name?.takeIf { it.isNotBlank() } ?: "Paired Controller"
            val isBleOnly = device.type == BluetoothDevice.DEVICE_TYPE_LE &&
                !devName.contains("AgroPulse-BT", ignoreCase = true)
            mapOf(
                "id" to device.address,
                "name" to devName,
                "address" to device.address,
                "transport" to if (isBleOnly) "ble" else "classic",
                "bonded" to true,
                "rssi" to null
            )
        }
        result.success(devices)
    }

    @SuppressLint("MissingPermission")
    private fun handleStartDiscovery(result: MethodChannel.Result) {
        val adapter = bluetoothAdapter
        if (adapter == null) {
            result.error("NO_BLUETOOTH", "Bluetooth hardware unavailable on this device", null)
            return
        }
        if (!hasRequiredPermissions()) {
            result.error("PERMISSION_DENIED", "Grant Bluetooth permissions before scanning", null)
            return
        }
        if (!adapter.isEnabled) {
            result.error("BLUETOOTH_OFF", "Enable Bluetooth before scanning for HC-05 or ESP32", null)
            return
        }
        if (!isLocationServicesEnabled()) {
            result.error(
                "LOCATION_OFF",
                "Turn on Android Location Services (GPS) to scan Bluetooth devices on Android 11 or older",
                null
            )
            return
        }

        registerReceiverIfNeeded()
        stopDiscoveryInternal()

        emitEvent(mapOf("type" to "discoveryState", "scanning" to true))

        // Emit bonded devices immediately so AgroPulse-BT / HC-05 appears without waiting
        adapter.bondedDevices.orEmpty().forEach { device ->
            val devName = device.name?.takeIf { it.isNotBlank() } ?: ""
            val isBleOnly = device.type == BluetoothDevice.DEVICE_TYPE_LE &&
                !devName.contains("AgroPulse-BT", ignoreCase = true)
            emitDeviceFound(
                device = device,
                transport = if (isBleOnly) "ble" else "classic",
                rssi = null
            )
        }

        if (adapter.isDiscovering) {
            adapter.cancelDiscovery()
        }
        adapter.startDiscovery()

        val scanner = adapter.bluetoothLeScanner
        if (scanner != null) {
            val settings = ScanSettings.Builder()
                .setScanMode(ScanSettings.SCAN_MODE_LOW_LATENCY)
                .build()
            scanner.startScan(null, settings, bleScanCallback)
            bleScanActive = true
        }

        mainHandler.removeCallbacks(discoveryStopRunnable)
        mainHandler.postDelayed(discoveryStopRunnable, DISCOVERY_TIMEOUT_MS)
        result.success(true)
    }

    @SuppressLint("MissingPermission")
    private fun stopDiscoveryInternal() {
        mainHandler.removeCallbacks(discoveryStopRunnable)
        val adapter = bluetoothAdapter ?: return
        val wasBleScanning = bleScanActive
        bleScanActive = false

        try {
            if (hasRequiredPermissions()) {
                if (adapter.isDiscovering) {
                    adapter.cancelDiscovery()
                }
                if (wasBleScanning) {
                    adapter.bluetoothLeScanner?.stopScan(bleScanCallback)
                }
            } else if (wasBleScanning) {
                try {
                    adapter.bluetoothLeScanner?.stopScan(bleScanCallback)
                } catch (_: SecurityException) {
                }
            }
        } catch (_: SecurityException) {
        } catch (_: Exception) {
        }
        emitEvent(mapOf("type" to "discoveryState", "scanning" to false))
    }

    @SuppressLint("MissingPermission")
    private fun handleConnect(
        address: String,
        transport: String,
        baudRate: Int,
        result: MethodChannel.Result
    ) {
        val adapter = bluetoothAdapter
        if (adapter == null) {
            result.error("NO_BLUETOOTH", "Bluetooth adapter unavailable", null)
            return
        }
        if (!hasRequiredPermissions()) {
            result.error("PERMISSION_DENIED", "Bluetooth permissions are missing", null)
            return
        }
        if (!adapter.isEnabled) {
            result.error("BLUETOOTH_OFF", "Bluetooth is turned off", null)
            return
        }

        stopDiscoveryInternal()
        val generation = connectionGeneration.incrementAndGet()
        disconnectInternal(reason = null)

        val device: BluetoothDevice = try {
            adapter.getRemoteDevice(address)
        } catch (e: IllegalArgumentException) {
            result.error("INVALID_ADDRESS", "Malformed MAC address: $address", null)
            return
        }

        activeAddress = address
        activeName = device.name?.takeIf { it.isNotBlank() } ?: address
        activeTransport = transport

        emitEvent(
            mapOf(
                "type" to "connectionState",
                "state" to "connecting",
                "address" to address,
                "name" to (activeName ?: address),
                "transport" to transport,
                "baudRate" to baudRate
            )
        )

        if (transport == "ble") {
            bleNegotiatedMtu = 23
            activeGatt = device.connectGatt(
                appContext,
                false,
                gattCallback,
                BluetoothDevice.TRANSPORT_LE
            )
            result.success(
                mapOf(
                    "status" to "connecting",
                    "transport" to "ble",
                    "baudRate" to baudRate
                )
            )
            return
        }

        // Classic RFCOMM SPP (9600 baud UART link on HC-05 / HC-06)
        val resultReplied = AtomicBoolean(false)
        readExecutor.execute {
            val socket: BluetoothSocket
            try {
                if (adapter.isDiscovering) {
                    adapter.cancelDiscovery()
                }
                socket = openClassicSocket(device)
            } catch (t: Throwable) {
                if (generation == connectionGeneration.get()) {
                    disconnectInternal(reason = "Classic SPP connect failed: ${t.message ?: "unknown error"}")
                }
                if (resultReplied.compareAndSet(false, true)) {
                    mainHandler.post {
                        result.error(
                            "CONNECT_FAILED",
                            "Failed to connect to $address over SPP (${baudRate} baud): ${t.message}",
                            null
                        )
                    }
                }
                return@execute
            }

            if (generation != connectionGeneration.get()) {
                try {
                    socket.close()
                } catch (_: IOException) {
                }
                if (resultReplied.compareAndSet(false, true)) {
                    mainHandler.post {
                        result.error(
                            "CONNECT_CANCELLED",
                            "Bluetooth connection superseded by newer request",
                            null
                        )
                    }
                }
                return@execute
            }

            try {
                synchronized(stateLock) {
                    if (generation != connectionGeneration.get()) {
                        throw IOException("Connection superseded")
                    }
                    classicSocket = socket
                    classicInput = socket.inputStream
                    classicOutput = socket.outputStream
                    readingActive.set(true)
                }
            } catch (t: Throwable) {
                try {
                    socket.close()
                } catch (_: IOException) {
                }
                disconnectInternal(reason = "Classic SPP stream init failed: ${t.message}")
                if (resultReplied.compareAndSet(false, true)) {
                    mainHandler.post {
                        result.error(
                            "CONNECT_FAILED",
                            "Failed to open serial streams for $address: ${t.message}",
                            null
                        )
                    }
                }
                return@execute
            }

            emitEvent(
                mapOf(
                    "type" to "connectionState",
                    "state" to "connected",
                    "address" to address,
                    "name" to (activeName ?: address),
                    "transport" to "classic",
                    "baudRate" to baudRate
                )
            )

            if (resultReplied.compareAndSet(false, true)) {
                mainHandler.post {
                    result.success(
                        mapOf(
                            "status" to "connected",
                            "transport" to "classic",
                            "baudRate" to baudRate
                        )
                    )
                }
            }

            startClassicReadLoop(socket.inputStream, generation)
        }
    }

    @SuppressLint("MissingPermission")
    private fun openClassicSocket(device: BluetoothDevice): BluetoothSocket {
        var primary: BluetoothSocket? = null
        return try {
            primary = device.createRfcommSocketToServiceRecord(SPP_UUID)
            pendingClassicSocket = primary
            primary.connect()
            pendingClassicSocket = null
            primary
        } catch (primaryError: Throwable) {
            pendingClassicSocket = null
            try {
                primary?.close()
            } catch (_: IOException) {
            }
            var insecure: BluetoothSocket? = null
            try {
                insecure = device.createInsecureRfcommSocketToServiceRecord(SPP_UUID)
                pendingClassicSocket = insecure
                insecure.connect()
                pendingClassicSocket = null
                insecure
            } catch (insecureError: Throwable) {
                pendingClassicSocket = null
                try {
                    insecure?.close()
                } catch (_: IOException) {
                }
                // Fallback to RFCOMM channel 1 for ESP32 / HC-05 clones with non-standard SDP records
                val method = device.javaClass.getMethod(
                    "createRfcommSocket",
                    Int::class.javaPrimitiveType
                )
                val fallback = method.invoke(device, 1) as BluetoothSocket
                pendingClassicSocket = fallback
                try {
                    fallback.connect()
                    fallback
                } catch (fallbackError: Throwable) {
                    try {
                        fallback.close()
                    } catch (_: IOException) {
                    }
                    throw fallbackError
                } finally {
                    pendingClassicSocket = null
                }
            }
        }
    }

    private fun startClassicReadLoop(input: InputStream, generation: Int) {
        val buffer = ByteArray(1024)
        while (readingActive.get() && generation == connectionGeneration.get()) {
            try {
                val count = input.read(buffer)
                if (count < 0) {
                    if (generation == connectionGeneration.get()) {
                        disconnectInternal(reason = "Remote Bluetooth socket reached EOF")
                    }
                    break
                }
                if (count > 0 && generation == connectionGeneration.get()) {
                    emitDataChunk(buffer.copyOf(count))
                }
            } catch (e: IOException) {
                if (readingActive.get() && generation == connectionGeneration.get()) {
                    disconnectInternal(reason = "Serial stream interrupted: ${e.message ?: "I/O error"}")
                }
                break
            }
        }
    }

    @SuppressLint("MissingPermission")
    private fun handleWrite(data: String, result: MethodChannel.Result) {
        val bytes = data.toByteArray(StandardCharsets.UTF_8)

        if (activeTransport == "ble") {
            val gatt = activeGatt
            val char = bleWriteChar
            if (gatt == null || char == null) {
                result.error("NOT_CONNECTED", "BLE UART characteristic is not ready", null)
                return
            }
            writeExecutor.execute {
                val replied = AtomicBoolean(false)
                try {
                    synchronized(writeLock) {
                        val chunkSize = (bleNegotiatedMtu - 3).coerceAtLeast(20)
                        var offset = 0
                        while (offset < bytes.size) {
                            if (activeGatt !== gatt) {
                                throw IOException("BLE GATT disconnected mid-write")
                            }
                            val end = (offset + chunkSize).coerceAtMost(bytes.size)
                            val chunk = bytes.copyOfRange(offset, end)
                            val latch = java.util.concurrent.CountDownLatch(1)
                            bleLastWriteStatus = BluetoothGatt.GATT_FAILURE
                            bleWriteLatch = latch

                            val writeType =
                                if ((char.properties and BluetoothGattCharacteristic.PROPERTY_WRITE) != 0) {
                                    BluetoothGattCharacteristic.WRITE_TYPE_DEFAULT
                                } else {
                                    BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
                                }
                            val supportsNoResp =
                                (char.properties and BluetoothGattCharacteristic.PROPERTY_WRITE_NO_RESPONSE) != 0

                            var writeSucceeded = false
                            for (attempt in 0 until 3) {
                                if (activeGatt !== gatt) {
                                    throw IOException("BLE GATT disconnected mid-write")
                                }
                                val initiated = dispatchBleWrite(gatt, char, chunk, writeType)
                                if (!initiated) {
                                    Thread.sleep(45L)
                                    continue
                                }
                                if (writeType == BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE) {
                                    bleWriteLatch = null
                                    Thread.sleep(15L)
                                    writeSucceeded = true
                                    break
                                }
                                val completed = latch.await(1500L, java.util.concurrent.TimeUnit.MILLISECONDS)
                                bleWriteLatch = null
                                if (completed && bleLastWriteStatus == BluetoothGatt.GATT_SUCCESS) {
                                    writeSucceeded = true
                                    break
                                }
                                break
                            }

                            if (!writeSucceeded && supportsNoResp &&
                                writeType != BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE &&
                                activeGatt === gatt
                            ) {
                                bleWriteLatch = null
                                val fallbackOk = dispatchBleWrite(
                                    gatt,
                                    char,
                                    chunk,
                                    BluetoothGattCharacteristic.WRITE_TYPE_NO_RESPONSE
                                )
                                if (fallbackOk) {
                                    Thread.sleep(15L)
                                    writeSucceeded = true
                                }
                            }

                            if (!writeSucceeded) {
                                bleWriteLatch = null
                                if (replied.compareAndSet(false, true)) {
                                    mainHandler.post {
                                        result.error(
                                            "WRITE_FAILED",
                                            "BLE UART write failed (status $bleLastWriteStatus)",
                                            null
                                        )
                                    }
                                }
                                return@execute
                            }
                            offset = end
                        }
                    }
                    if (replied.compareAndSet(false, true)) {
                        mainHandler.post { result.success(true) }
                    }
                } catch (t: Throwable) {
                    bleWriteLatch = null
                    if (replied.compareAndSet(false, true)) {
                        mainHandler.post {
                            result.error("WRITE_FAILED", t.message ?: "BLE write interrupted", null)
                        }
                    }
                }
            }
            return
        }

        val output = classicOutput
        if (output == null || classicSocket?.isConnected != true) {
            result.error("NOT_CONNECTED", "Bluetooth Classic SPP socket is not connected", null)
            return
        }

        writeExecutor.execute {
            val replied = AtomicBoolean(false)
            try {
                synchronized(writeLock) {
                    output.write(bytes)
                    output.flush()
                }
                if (replied.compareAndSet(false, true)) {
                    mainHandler.post { result.success(true) }
                }
            } catch (t: Throwable) {
                disconnectInternal(reason = "Serial write failed: ${t.message}")
                if (replied.compareAndSet(false, true)) {
                    mainHandler.post {
                        result.error("WRITE_FAILED", t.message ?: "Failed to write bytes", null)
                    }
                }
            }
        }
    }

    @SuppressLint("MissingPermission")
    private fun handleReadRssi(result: MethodChannel.Result) {
        if (activeTransport == "ble" && activeGatt != null && hasRequiredPermissions()) {
            try {
                activeGatt?.readRemoteRssi()
            } catch (_: SecurityException) {
            }
            result.success(null)
            return
        }
        result.success(if (classicSocket?.isConnected == true) -58 else null)
    }

    @SuppressLint("MissingPermission")
    private fun disconnectInternal(reason: String?) {
        val lastAddress: String?
        val lastName: String?
        val wasActive: Boolean
        val sockToClose: BluetoothSocket?
        val pendingSockToClose: BluetoothSocket?
        val inputToClose: InputStream?
        val outputToClose: OutputStream?
        val gattToClose: BluetoothGatt?

        synchronized(stateLock) {
            wasActive = activeAddress != null || classicSocket != null || activeGatt != null
            lastAddress = activeAddress
            lastName = activeName

            readingActive.set(false)
            inputToClose = classicInput
            outputToClose = classicOutput
            sockToClose = classicSocket
            pendingSockToClose = pendingClassicSocket
            gattToClose = activeGatt

            classicInput = null
            classicOutput = null
            classicSocket = null
            pendingClassicSocket = null
            activeGatt = null
            bleWriteChar = null
            bleDiscoveryStarted = false
            bleConnectionEmitted = false
            activeAddress = null
            activeName = null
        }

        try {
            pendingSockToClose?.close()
        } catch (_: IOException) {
        }
        try {
            inputToClose?.close()
        } catch (_: IOException) {
        }
        try {
            outputToClose?.close()
        } catch (_: IOException) {
        }
        try {
            sockToClose?.close()
        } catch (_: IOException) {
        }

        try {
            gattToClose?.disconnect()
        } catch (_: SecurityException) {
        } catch (_: Exception) {
        }
        try {
            gattToClose?.close()
        } catch (_: SecurityException) {
        } catch (_: Exception) {
        }

        bleMtuFallbackRunnable?.let { mainHandler.removeCallbacks(it) }
        bleMtuFallbackRunnable = null
        bleWriteLatch?.countDown()
        bleWriteLatch = null

        if (wasActive && reason != null) {
            emitEvent(
                mapOf(
                    "type" to "connectionState",
                    "state" to "disconnected",
                    "address" to (lastAddress ?: ""),
                    "name" to (lastName ?: ""),
                    "message" to reason
                )
            )
        }
    }

    private fun registerReceiverIfNeeded() {
        if (receiverRegistered) return
        val filter = IntentFilter().apply {
            addAction(BluetoothDevice.ACTION_FOUND)
            addAction(BluetoothAdapter.ACTION_DISCOVERY_FINISHED)
            addAction(BluetoothDevice.ACTION_ACL_DISCONNECTED)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            appContext.registerReceiver(bluetoothReceiver, filter, Context.RECEIVER_EXPORTED)
        } else {
            appContext.registerReceiver(bluetoothReceiver, filter)
        }
        receiverRegistered = true
    }

    private fun unregisterReceiverIfNeeded() {
        if (!receiverRegistered) return
        try {
            appContext.unregisterReceiver(bluetoothReceiver)
        } catch (_: IllegalArgumentException) {
        }
        receiverRegistered = false
    }

    @SuppressLint("MissingPermission")
    private fun dispatchBleWrite(
        gatt: BluetoothGatt,
        char: BluetoothGattCharacteristic,
        chunk: ByteArray,
        writeType: Int
    ): Boolean {
        return try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                gatt.writeCharacteristic(char, chunk, writeType) == BluetoothGatt.GATT_SUCCESS
            } else {
                @Suppress("DEPRECATION")
                char.writeType = writeType
                @Suppress("DEPRECATION")
                char.value = chunk
                @Suppress("DEPRECATION")
                gatt.writeCharacteristic(char)
            }
        } catch (_: SecurityException) {
            false
        } catch (_: Exception) {
            false
        }
    }

    @SuppressLint("MissingPermission")
    private fun emitBleConnectedIfNeeded(gatt: BluetoothGatt) {
        if (bleConnectionEmitted) return
        bleConnectionEmitted = true
        emitEvent(
            mapOf(
                "type" to "connectionState",
                "state" to "connected",
                "address" to (activeAddress ?: ""),
                "name" to (activeName ?: "ESP32 BLE"),
                "transport" to "ble",
                "baudRate" to 9600
            )
        )
        mainHandler.postDelayed({
            try {
                if (activeGatt === gatt && hasRequiredPermissions()) {
                    gatt.readRemoteRssi()
                }
            } catch (_: SecurityException) {
            } catch (_: Exception) {
            }
        }, 160L)
    }

    @SuppressLint("MissingPermission")
    private fun emitDeviceFound(
        device: BluetoothDevice,
        transport: String,
        rssi: Int?,
        overrideName: String? = null
    ) {
        val name = overrideName?.takeIf { it.isNotBlank() }
            ?: device.name?.takeIf { it.isNotBlank() }
            ?: "Unknown Device"
        emitEvent(
            mapOf(
                "type" to "deviceFound",
                "device" to mapOf(
                    "id" to device.address,
                    "name" to name,
                    "address" to device.address,
                    "transport" to transport,
                    "bonded" to (device.bondState == BluetoothDevice.BOND_BONDED),
                    "rssi" to rssi
                )
            )
        )
    }

    private fun emitDataChunk(bytes: ByteArray) {
        val chunk = String(bytes, StandardCharsets.UTF_8)
        emitEvent(
            mapOf(
                "type" to "data",
                "bytes" to chunk,
                "rawBytes" to bytes
            )
        )
    }

    private fun emitEvent(payload: Map<String, Any?>) {
        mainHandler.post {
            eventSink?.success(payload)
        }
    }

    private fun getParcelableDevice(intent: Intent): BluetoothDevice? {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE, BluetoothDevice::class.java)
        } else {
            @Suppress("DEPRECATION")
            intent.getParcelableExtra(BluetoothDevice.EXTRA_DEVICE)
        }
    }
}
