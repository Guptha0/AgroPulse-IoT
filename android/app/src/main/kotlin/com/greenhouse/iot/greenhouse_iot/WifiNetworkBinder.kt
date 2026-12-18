package com.greenhouse.iot.greenhouse_iot

import android.app.Activity
import android.content.Context
import android.content.Intent
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.wifi.WifiNetworkSpecifier
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.net.Inet4Address
import java.util.concurrent.atomic.AtomicBoolean

/**
 * Binds socket traffic to the ESP32 Wi-Fi network (SoftAP "AgroPulse-AP" or LAN)
 * so TCP connections succeed even when Android cellular mobile data stays enabled.
 */
class WifiNetworkBinder(context: Context) : MethodChannel.MethodCallHandler {

    companion object {
        const val METHOD_CHANNEL = "com.greenhouse.iot/wifi_network"
        private const val DEFAULT_SOFTAP_PREFIX = "192.168.4."
    }

    private val appContext: Context = context.applicationContext
    private val activityRef: Activity? = context as? Activity
    private val mainHandler = Handler(Looper.getMainLooper())
    private val connectivityManager =
        appContext.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager

    private var activeNetworkCallback: ConnectivityManager.NetworkCallback? = null

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "bindToWifi" -> {
                val targetHost = call.argument<String>("targetHost") ?: ""
                result.success(bindToActiveWifi(targetHost))
            }
            "connectToSoftAp" -> {
                val ssid = call.argument<String>("ssid") ?: "AgroPulse-AP"
                val passphrase = call.argument<String>("passphrase") ?: ""
                connectToSoftAp(ssid, passphrase, result)
            }
            "openWifiSettings" -> {
                result.success(openWifiSettings())
            }
            "unbindNetwork" -> {
                unbind()
                result.success(true)
            }
            else -> result.notImplemented()
        }
    }

    private fun bindToActiveWifi(targetHost: String): Boolean {
        return try {
            val cm = connectivityManager ?: return false
            val wifiNetwork = findMatchingWifiNetwork(cm, targetHost) ?: return false
            cm.bindProcessToNetwork(wifiNetwork)
        } catch (_: SecurityException) {
            false
        } catch (_: Exception) {
            false
        }
    }

    @Suppress("DEPRECATION")
    private fun findMatchingWifiNetwork(cm: ConnectivityManager, targetHost: String): Network? {
        return try {
            val trimmedHost = targetHost.trim()
            val wantsEspSoftAp = trimmedHost.startsWith(DEFAULT_SOFTAP_PREFIX)
            var fallbackWifi: Network? = null

            for (network in cm.allNetworks) {
                val caps = cm.getNetworkCapabilities(network) ?: continue
                if (!caps.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) ||
                    !caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                ) {
                    continue
                }

                val lp = try {
                    cm.getLinkProperties(network)
                } catch (_: Exception) {
                    null
                }

                if (wantsEspSoftAp) {
                    if (linkMatchesPrefix(lp, DEFAULT_SOFTAP_PREFIX)) {
                        return network
                    }
                    continue
                }

                val hostPrefix = extractIpv4Prefix(trimmedHost)
                if (hostPrefix != null && linkMatchesPrefix(lp, hostPrefix)) {
                    return network
                }
                if (fallbackWifi == null) {
                    fallbackWifi = network
                }
            }
            fallbackWifi
        } catch (_: Exception) {
            null
        }
    }

    private fun linkMatchesPrefix(lp: LinkProperties?, prefix: String): Boolean {
        if (lp == null) return false
        for (la in lp.linkAddresses) {
            val addr = la.address
            if (addr is Inet4Address && (addr.hostAddress ?: "").startsWith(prefix)) {
                return true
            }
        }
        for (route in lp.routes) {
            val gw = route.gateway?.hostAddress ?: ""
            if (gw.startsWith(prefix)) {
                return true
            }
        }
        return false
    }

    private fun extractIpv4Prefix(host: String): String? {
        val parts = host.split('.')
        if (parts.size != 4) return null
        if (parts.any { it.toIntOrNull() == null }) return null
        return "${parts[0]}.${parts[1]}.${parts[2]}."
    }

    private fun connectToSoftAp(
        ssid: String,
        passphrase: String,
        result: MethodChannel.Result
    ) {
        val cm = connectivityManager
        if (cm == null) {
            result.success(mapOf("bound" to false, "error" to "ConnectivityManager unavailable"))
            return
        }

        // Fast path: phone is already on the 192.168.4.x ESP32 SoftAP
        val existing = findMatchingWifiNetwork(cm, "192.168.4.1")
        if (existing != null) {
            val bound = try {
                cm.bindProcessToNetwork(existing)
            } catch (_: Exception) {
                false
            }
            result.success(mapOf("bound" to bound, "alreadyConnected" to true))
            return
        }

        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
            result.success(mapOf("bound" to false, "needsManualWifi" to true))
            return
        }

        safeUnregisterCallback(cm)

        val replied = AtomicBoolean(false)
        fun finish(payload: Map<String, Any?>) {
            if (replied.compareAndSet(false, true)) {
                mainHandler.post { result.success(payload) }
            }
        }

        try {
            val specifierBuilder = WifiNetworkSpecifier.Builder().setSsid(ssid)
            if (passphrase.isNotEmpty()) {
                specifierBuilder.setWpa2Passphrase(passphrase)
            }

            val request = NetworkRequest.Builder()
                .addTransportType(NetworkCapabilities.TRANSPORT_WIFI)
                .removeCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                .setNetworkSpecifier(specifierBuilder.build())
                .build()

            val callback = object : ConnectivityManager.NetworkCallback() {
                private var settled = false
                private var fallbackBindRunnable: Runnable? = null

                private fun bindAndComplete(network: Network) {
                    if (settled) return
                    settled = true
                    fallbackBindRunnable?.let { mainHandler.removeCallbacks(it) }
                    fallbackBindRunnable = null
                    val bound = try {
                        cm.bindProcessToNetwork(network)
                    } catch (_: Exception) {
                        false
                    }
                    finish(mapOf("bound" to bound, "viaSpecifier" to true))
                }

                override fun onAvailable(network: Network) {
                    val lp = try {
                        cm.getLinkProperties(network)
                    } catch (_: Exception) {
                        null
                    }
                    val hasIpv4 = lp?.linkAddresses?.any { it.address is Inet4Address } == true
                    if (hasIpv4) {
                        bindAndComplete(network)
                    } else {
                        val delayed = Runnable { bindAndComplete(network) }
                        fallbackBindRunnable = delayed
                        mainHandler.postDelayed(delayed, 450L)
                    }
                }

                override fun onLinkPropertiesChanged(
                    network: Network,
                    linkProperties: LinkProperties
                ) {
                    if (linkProperties.linkAddresses.any { it.address is Inet4Address }) {
                        bindAndComplete(network)
                    }
                }

                override fun onUnavailable() {
                    fallbackBindRunnable?.let { mainHandler.removeCallbacks(it) }
                    fallbackBindRunnable = null
                    finish(mapOf("bound" to false, "unavailable" to true))
                }

                override fun onLost(network: Network) {
                    try {
                        cm.bindProcessToNetwork(null)
                    } catch (_: Exception) {
                    }
                }
            }

            activeNetworkCallback = callback
            cm.requestNetwork(request, callback, 20_000)
        } catch (e: SecurityException) {
            safeUnregisterCallback(cm)
            finish(mapOf("bound" to false, "needsManualWifi" to true, "error" to e.message))
        } catch (e: Exception) {
            safeUnregisterCallback(cm)
            finish(mapOf("bound" to false, "error" to (e.message ?: "Wi-Fi request failed")))
        }
    }

    private fun openWifiSettings(): Boolean {
        val intent = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            Intent(Settings.Panel.ACTION_WIFI)
        } else {
            Intent(Settings.ACTION_WIFI_SETTINGS)
        }
        return try {
            val targetCtx = activityRef ?: appContext
            if (targetCtx === appContext) {
                intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            targetCtx.startActivity(intent)
            true
        } catch (_: Exception) {
            try {
                val fallback = Intent(Settings.ACTION_WIFI_SETTINGS)
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                appContext.startActivity(fallback)
                true
            } catch (_: Exception) {
                false
            }
        }
    }

    private fun safeUnregisterCallback(cm: ConnectivityManager?) {
        val cb = activeNetworkCallback ?: return
        activeNetworkCallback = null
        try {
            cm?.unregisterNetworkCallback(cb)
        } catch (_: Exception) {
        }
    }

    fun unbind() {
        val cm = connectivityManager
        safeUnregisterCallback(cm)
        try {
            cm?.bindProcessToNetwork(null)
        } catch (_: Exception) {
        }
    }
}
