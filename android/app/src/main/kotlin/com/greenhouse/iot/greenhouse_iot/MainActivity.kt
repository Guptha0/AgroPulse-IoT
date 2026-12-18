package com.greenhouse.iot.greenhouse_iot

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var bluetoothBridge: BluetoothSerialBridge? = null
    private var wifiNetworkBinder: WifiNetworkBinder? = null
    private var btMethodChannel: MethodChannel? = null
    private var btEventChannel: EventChannel? = null
    private var wifiMethodChannel: MethodChannel? = null
    private var diagnosticsMethodChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val bridge = BluetoothSerialBridge(this)
        bluetoothBridge = bridge

        val wifiBinder = WifiNetworkBinder(this)
        wifiNetworkBinder = wifiBinder

        btMethodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            BluetoothSerialBridge.METHOD_CHANNEL
        ).also { it.setMethodCallHandler(bridge) }

        btEventChannel = EventChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            BluetoothSerialBridge.EVENT_CHANNEL
        ).also { it.setStreamHandler(bridge) }

        wifiMethodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            WifiNetworkBinder.METHOD_CHANNEL
        ).also { it.setMethodCallHandler(wifiBinder) }

        diagnosticsMethodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.greenhouse.iot/diagnostics"
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                if (call.method == "shareReport") {
                    val subject = call.argument<String>("subject") ?: "AgroPulse IoT Bug Report"
                    val body = call.argument<String>("body") ?: ""
                    try {
                        val sendIntent = Intent(Intent.ACTION_SEND).apply {
                            type = "text/plain"
                            putExtra(Intent.EXTRA_SUBJECT, subject)
                            putExtra(Intent.EXTRA_TEXT, body)
                        }
                        startActivity(Intent.createChooser(sendIntent, subject))
                        result.success(true)
                    } catch (_: Exception) {
                        result.success(false)
                    }
                } else {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onRequestPermissionsResult(
        requestCode: Int,
        permissions: Array<out String>,
        grantResults: IntArray
    ) {
        if (bluetoothBridge?.onRequestPermissionsResult(requestCode, permissions, grantResults) == true) {
            return
        }
        super.onRequestPermissionsResult(requestCode, permissions, grantResults)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (bluetoothBridge?.onActivityResult(requestCode, resultCode) == true) {
            return
        }
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onDestroy() {
        btMethodChannel?.setMethodCallHandler(null)
        btMethodChannel = null
        btEventChannel?.setStreamHandler(null)
        btEventChannel = null
        wifiMethodChannel?.setMethodCallHandler(null)
        wifiMethodChannel = null
        diagnosticsMethodChannel?.setMethodCallHandler(null)
        diagnosticsMethodChannel = null
        bluetoothBridge?.dispose()
        bluetoothBridge = null
        wifiNetworkBinder?.unbind()
        wifiNetworkBinder = null
        super.onDestroy()
    }
}
