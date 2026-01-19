import 'dart:async';
import 'dart:io';

import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashController extends GetxController {
  late Timer timer;
  Rx<DonorData> donor = DonorData().obs;
  final LocalAuthentication authentication = LocalAuthentication();

  nextScreen() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    String id = preferences.getString('id') ?? "";
    if (id == "") {
      timer = Timer(const Duration(seconds: 2), () {
        Get.toNamed(AppRouters.welcome);
      });
    } else {
      donor = await NeedFunction().getLoginUserDetails();
      if (donor.value.lastDonate == null) {
        timer = Timer(const Duration(seconds: 2), () {
          Get.toNamed(AppRouters.registration);
        });
      } else {
        timer = Timer(const Duration(seconds: 2), () {
          Get.toNamed(AppRouters.bottombar);
        });
      }
    }
  }

  Future<void> authenticate() async {
    try {
      bool authenticated = await authentication.authenticate(
          localizedReason: "DonorJunction",
          options: const AuthenticationOptions(
            stickyAuth: true,
            biometricOnly: false,
          ));
      if (authenticated) {
        nextScreen();
      } else {
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
      }
    } catch (e) {
      debugPrint("$e");
    }
  }

  fingerLockCheck() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    bool lockON = preferences.getBool("finger") ?? false;
    if (lockON) {
      authenticate();
    } else {
      nextScreen();
    }
  }

  @override
  void onInit() {
    fingerLockCheck();
    super.onInit();
  }
}
