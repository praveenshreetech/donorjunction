package com.userjunction

import android.annotation.TargetApi
import android.app.NotificationChannel
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.Headers.Companion.toHeaders
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.Service
import android.content.Intent
import android.util.Log
import android.os.Build
import android.os.IBinder
import android.os.Looper
import android.location.Location
import io.flutter.plugin.common.MethodChannel
import androidx.core.app.NotificationCompat
import com.google.android.gms.location.*
import android.content.pm.ServiceInfo
import okhttp3.*
import java.io.IOException
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor

class LocationService : Service() {

    private lateinit var fusedLocationClient: FusedLocationProviderClient
    private lateinit var locationCallback: LocationCallback
    private var methodChannel: MethodChannel? = null
    private lateinit var flutterEngine: FlutterEngine


    override fun onCreate() {
        super.onCreate()

        flutterEngine = FlutterEngine(this)
        flutterEngine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint.createDefault()
        )

        

        methodChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.example.location_service"
        )
        fusedLocationClient = LocationServices.getFusedLocationProviderClient(this)

        createNotificationChannel()
        startForegroundService()
        startLocationUpdates()
    }

    @TargetApi(Build.VERSION_CODES.ECLAIR)
    private fun startForegroundService() {
        val notificationIntent = Intent(this, MainActivity::class.java)
        val pendingIntent =
            PendingIntent.getActivity(this, 0, notificationIntent, PendingIntent.FLAG_IMMUTABLE)
    
        val notification = NotificationCompat.Builder(this, CHANNEL_ID)
            .build()
    
        val foregroundServiceType =
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q)
                ServiceInfo.FOREGROUND_SERVICE_TYPE_LOCATION
            else
                null
    
        // Start foreground service with type if available
        if (foregroundServiceType != null) {
            startForeground(1, notification, foregroundServiceType)
            
        } else {
            startForeground(1, notification)
            
        }
    
    
    }


    private fun startLocationUpdates() {
        Log.d("locationUpdate", "Loc: ")
        val locationRequest = LocationRequest.create().apply {
            interval =  2 * 60 * 60 * 1000
            fastestInterval = 1 * 60 * 60 * 1000
            priority = LocationRequest.PRIORITY_HIGH_ACCURACY
        }

        locationCallback = object : LocationCallback() {
            override fun onLocationResult(locationResult: LocationResult) {
                locationResult ?: return
                for (location in locationResult.locations) {
                    val locData = "${location.latitude},${location.longitude}"
                    Log.d("locationUpdate", "Loc: $locData")

                    // Send location data to Flutter via MethodChannel
                    methodChannel?.invokeMethod("locationUpdate", locData)
                }
            }
        }

        fusedLocationClient.requestLocationUpdates(
            locationRequest,
            locationCallback,
            Looper.getMainLooper()
        )
    }

    private fun createNotificationChannel() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            val serviceChannel = NotificationChannel(
                CHANNEL_ID,
                "Location Service Channel",
                NotificationManager.IMPORTANCE_LOW
            )
            val manager = getSystemService(NotificationManager::class.java)
            manager.createNotificationChannel(serviceChannel)
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        fusedLocationClient.removeLocationUpdates(locationCallback)
    }

    override fun onBind(intent: Intent?): IBinder? {
        return null
    }

    companion object {
        private const val CHANNEL_ID = "LocationServiceChannel"
    }
}
