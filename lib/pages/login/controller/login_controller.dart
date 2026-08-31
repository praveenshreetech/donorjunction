import 'dart:async';
import 'package:donorjunction/api/firebase_api.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/login/controller/smsauto.dart';
import 'package:donorjunction/pages/login/model/login_models.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_auth/smart_auth.dart';

class LoginController extends GetxController {
  RxBool tc = false.obs;
  TextEditingController numbercontroller = TextEditingController();
  TextEditingController otpcontroller = TextEditingController();
  RxInt secondsRemaining = 30.obs;
  Rx<DonorData> donor = DonorData().obs;
  late Timer timer;
  RxBool isloading = false.obs;
  late final SmsRetriever smsRetriever;

  mobilenumberpage() {
    if (tc.value) {
      Get.toNamed(AppRouters.mobile);
    } else {
      NeedFunction.toastmsg(
          "Please agree to our terms of use and privacy policy.");
    }
  }

  sendotp(bool onNext) async {
    if (numbercontroller.text.trim().length == 10) {
      try {
        isloading.value = true;
        MobileNumberModel mobileNumberModel = MobileNumberModel(
          mobile_number: numbercontroller.text.trim(),
        );
        var result = await NetworkHandler.post(
            mobileNumberModel.tomap(), "${AppString.baseUrl}login");

        if (result['success']) {
          NeedFunction.toastmsg('OTP sending...');
          secondsRemaining.value = 30;
          resendtime();
          if (onNext) {
            smsRetriever = SmsRetrieverImpl(
              SmartAuth(),
            );
            Get.toNamed(AppRouters.otp);
          }
        } else {
          NeedFunction.toastmsg(
              result['message'] ?? 'Something went wrong. Please try again.');
        }
      } catch (e) {
        NeedFunction.toastmsg("Error: $e");
      } finally {
        isloading.value = false;
      }
    } else {
      NeedFunction.toastmsg('Mobile number must be 10 digits.');
    }
  }

  otpverifi() async {
    String fcmkey = await FirebaseApi().initNotifications();
    SharedPreferences pref = await SharedPreferences.getInstance();
    if (otpcontroller.text.trim().length < 4) {
      NeedFunction.toastmsg('OTP must be 4 characters.');
    } else {
      OTPModel otpModel = OTPModel(
          mobile_number: numbercontroller.text.trim(),
          otp: otpcontroller.text.trim(),
          fcm_key: fcmkey);
      var result = await NetworkHandler.post(
          otpModel.tomap(), "${AppString.baseUrl}otp_verification");
      if (result['success']) {
        DonorModel donorModel = DonorModel.fromJson(result);
        donor.value = donorModel.data!;
        pref.setString('id', donor.value.id ?? "");
        if (donor.value.lastDonate == null) {
          Get.toNamed(AppRouters.registration);
        } else {
          Get.toNamed(AppRouters.done);
        }
      } else {
        NeedFunction.toastmsg("${result['message']}");
      }
    }
  }

  resendtime() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (secondsRemaining.value != 0) {
        secondsRemaining.value = secondsRemaining.value - 1;
      } else {}
    });
  }
}
