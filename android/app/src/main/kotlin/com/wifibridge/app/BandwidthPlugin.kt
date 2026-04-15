package com.wifibridge.app

import android.app.Activity
import android.net.TrafficStats
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

class BandwidthPlugin : MethodCallHandler {
    companion object {
        const val CHANNEL = "com.wifibridge.app/bandwidth"
        
        fun registerWith(flutterEngine: FlutterEngine) {
            val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            channel.setMethodCallHandler(BandwidthPlugin())
        }
    }

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getStats" -> {
                try {
                    val stats = getTrafficStats()
                    result.success(stats)
                } catch (e: Exception) {
                    result.error("TRAFFIC_STATS_ERROR", e.message, null)
                }
            }
            "getAppStats" -> {
                try {
                    val stats = getAppTrafficStats()
                    result.success(stats)
                } catch (e: Exception) {
                    result.error("TRAFFIC_STATS_ERROR", e.message, null)
                }
            }
            else -> result.notImplemented()
        }
    }

    private fun getTrafficStats(): Map<String, Long> {
        val totalRx = TrafficStats.getTotalRxBytes()
        val totalTx = TrafficStats.getTotalTxBytes()
        val mobileRx = TrafficStats.getMobileRxBytes()
        val mobileTx = TrafficStats.getMobileTxBytes()

        // Calculate WiFi traffic (total - mobile)
        val wifiRx = if (totalRx > 0 && mobileRx > 0) {
            totalRx - mobileRx
        } else 0L

        val wifiTx = if (totalTx > 0 && mobileTx > 0) {
            totalTx - mobileTx
        } else 0L

        return hashMapOf(
            "totalRxBytes" to totalRx,
            "totalTxBytes" to totalTx,
            "mobileRxBytes" to mobileRx,
            "mobileTxBytes" to mobileTx,
            "wifiRxBytes" to wifiRx,
            "wifiTxBytes" to wifiTx,
            "timestamp" to System.currentTimeMillis()
        )
    }

    private fun getAppTrafficStats(): Map<String, Long> {
        val uid = android.os.Process.myUid()
        val appRx = TrafficStats.getUidRxBytes(uid)
        val appTx = TrafficStats.getUidTxBytes(uid)
        val appRxPackets = TrafficStats.getUidRxPackets(uid)
        val appTxPackets = TrafficStats.getUidTxPackets(uid)

        return hashMapOf(
            "appRxBytes" to appRx,
            "appTxBytes" to appTx,
            "appRxPackets" to appRxPackets,
            "appTxPackets" to appTxPackets,
            "timestamp" to System.currentTimeMillis()
        )
    }
}
