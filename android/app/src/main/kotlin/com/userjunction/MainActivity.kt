package com.userjunction

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.FlutterFragmentActivity
import android.os.Bundle
import io.flutter.plugin.common.MethodChannel
import android.content.Intent
import android.window.OnBackInvokedCallback
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.android.FlutterView
import io.flutter.embedding.engine.dart.DartExecutor


class MainActivity: FlutterFragmentActivity(){
    private  val  CHANNEL ="com.example.location_service";

    private lateinit var flutterEngine: FlutterEngine

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "startLocationUpdates" -> {
                    startService()
                    result.success("Location updates started")
                }
                "stopLocationUpdates" -> {
                    stopService()
                    result.success("Location updates stopped")
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    private fun startService() {
        val serviceIntent = Intent(this, LocationService::class.java)
        startService(serviceIntent)
    }

    private fun stopService() {
        val serviceIntent = Intent(this, LocationService::class.java)
        stopService(serviceIntent)
    }
}
