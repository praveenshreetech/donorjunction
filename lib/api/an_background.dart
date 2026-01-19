import 'package:donorjunction/api/location_update.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class AnBackground {
  static const MethodChannel platform =
      MethodChannel('com.example.location_service');
  Location location = Location();

  getLocation() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return null;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return null;
      }
    }

    startService();
  }

  Future<void> methodCallHandler(MethodCall call) async {
    RxString location = "".obs;
    if (call.method == "locationUpdate") {
      location.value = call.arguments.toString();
      final loList = location.value.split(",");

      LatLng latLng = LatLng(double.parse(loList[0]), double.parse(loList[1]));

      LocationUpdate().locationupdate(latLng);
    }
  }

  Future<void> startService() async {
    try {
      await platform.invokeMethod("startLocationUpdates");
    } on PlatformException catch (e) {
      debugPrint("Failed to start location updates: ${e.message}");
    }
  }

  void stopService() {
    platform.invokeMethod("stopLocationUpdates");
  }
}
