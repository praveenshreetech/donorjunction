import 'dart:async';

import 'package:app_settings/app_settings.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsController extends GetxController {
  final LocalAuthentication authentication = LocalAuthentication();
  final Location location = Location();
  Rx<DonorData> donor = DonorData().obs;
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  RxBool isSupportSate = false.obs;
  RxBool fingerprintlock = false.obs;
  RxBool notificationON = true.obs;
  RxBool onLocation = false.obs;

  fingerCheck() async {
    donor = await NeedFunction().getLoginUserDetails();
    onLocation.value = await location.serviceEnabled();
    SharedPreferences preferences = await SharedPreferences.getInstance();
    fingerprintlock.value = preferences.getBool("finger") ?? false;
    notificationON.value = preferences.getBool("noti") ?? true;
    Timer.periodic(const Duration(seconds: 2), (Timer t) async {
      onLocation.value = await location.serviceEnabled();
    });

    authentication.isDeviceSupported().then((onValue) {
      isSupportSate.value = onValue;
    });
  }

  Future<void> getAvailableBiometrics() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    if (isSupportSate.value) {
      List<BiometricType> availbleBiometrics =
          await authentication.getAvailableBiometrics();
      debugPrint("List of availableBiometrics : $availbleBiometrics");
      if (availbleBiometrics.isEmpty) {
        NeedFunction.toastmsg("please enable biometric login in settings.");
      } else {
        fingerprintlock.value = !fingerprintlock.value;
        if (fingerprintlock.value) {
          preferences.setBool("finger", true);
        } else {
          preferences.setBool("finger", false);
        }
      }
    } else {
      fingerprintlock.value = false;
      NeedFunction.toastmsg("Fingerprint lock not supported on your mobile.");
    }
  }

  stopNotification() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    if (notificationON.value) {
      notificationON.value = false;
      await preferences.setBool("noti", false);
      NeedFunction.toastmsg("Notifications disabled.");
    } else {
      await messaging.requestPermission();
      notificationON.value = true;
      await preferences.setBool("noti", true);
      NeedFunction.toastmsg("Notifications enabled.");
    }
  }

  stopLocation() async {
    bool serviceEnabled = await location.serviceEnabled();
    if (serviceEnabled) {
      AppSettings.openAppSettings(type: AppSettingsType.location);
    } else {
      await location.requestService();
    }
  }

  @override
  void onInit() {
    fingerCheck();
    super.onInit();
  }
}
