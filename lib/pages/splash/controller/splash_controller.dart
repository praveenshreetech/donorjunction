// import 'dart:async';
// import 'dart:io';

// import 'package:donorjunction/model/donor_model.dart';
// import 'package:donorjunction/routers/routers.dart';
// import 'package:donorjunction/values/needfunction.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:get/get.dart';
// import 'package:local_auth/local_auth.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SplashController extends GetxController {
//   late Timer timer;
//   Rx<DonorData> donor = DonorData().obs;
//   final LocalAuthentication authentication = LocalAuthentication();

//   nextScreen() async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     String id = preferences.getString('id') ?? "";
//     if (id == "") {
//       timer = Timer(const Duration(seconds: 2), () {
//         Get.toNamed(AppRouters.welcome);
//       });
//     } else {
//       donor = await NeedFunction().getLoginUserDetails();
//       if (donor.value.lastDonate == null) {
//         timer = Timer(const Duration(seconds: 2), () {
//           Get.toNamed(AppRouters.registration);
//         });
//       } else {
//         timer = Timer(const Duration(seconds: 2), () {
//           Get.toNamed(AppRouters.bottombar);
//         });
//       }
//     }
//   }

//   Future<void> authenticate() async {
//     try {
//       bool authenticated = await authentication.authenticate(
//           localizedReason: "DonorJunction",
//           options: const AuthenticationOptions(
//             stickyAuth: true,
//             biometricOnly: false,
//           ));
//       if (authenticated) {
//         nextScreen();
//       } else {
//         if (Platform.isAndroid) {
//           SystemNavigator.pop();
//         } else if (Platform.isIOS) {
//           exit(0);
//         }
//       }
//     } catch (e) {
//       debugPrint("$e");
//     }
//   }

//   fingerLockCheck() async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     bool lockON = preferences.getBool("finger") ?? false;
//     if (lockON) {
//       authenticate();
//     } else {
//       nextScreen();
//     }
//   }

//   @override
//   void onInit() {
//     fingerLockCheck();
//     super.onInit();
//   }
// }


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
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String id = preferences.getString('id') ?? "";

      if (id == "") {
        // ✅ no saved login → go to welcome
        timer = Timer(const Duration(seconds: 2), () {
          Get.toNamed(AppRouters.welcome);
        });
      } else {
        // ✅ has saved login → try API
        try {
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

        } catch (e) {
          // ✅ API failed (backend offline/no internet)
          // user was logged in before → go to home with saved data
          debugPrint('API error: $e');
          timer = Timer(const Duration(seconds: 2), () {
            Get.toNamed(AppRouters.bottombar);
          });
        }
      }

    } catch (e) {
      // ✅ SharedPreferences failed → go to welcome
      debugPrint('nextScreen error: $e');
      timer = Timer(const Duration(seconds: 2), () {
        Get.toNamed(AppRouters.welcome);
      });
    }
  }

  Future<void> authenticate() async {
    try {
      bool authenticated = await authentication.authenticate(
        localizedReason: "DonorJunction",
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: false,
        ),
      );
      if (authenticated) {
        nextScreen();
      } else {
        // ✅ user cancelled auth → close app
        if (Platform.isAndroid) {
          SystemNavigator.pop();
        } else if (Platform.isIOS) {
          exit(0);
        }
      }
    } catch (e) {
      // ✅ auth error → still try to navigate
      debugPrint('Auth error: $e');
      nextScreen();
    }
  }

  fingerLockCheck() async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      bool lockON = preferences.getBool("finger") ?? false;
      if (lockON) {
        authenticate();
      } else {
        nextScreen();
      }
    } catch (e) {
      // ✅ prefs error → fallback
      debugPrint('fingerLockCheck error: $e');
      nextScreen();
    }
  }

  @override
  void onInit() {
    fingerLockCheck();
    super.onInit();
  }

  @override
  void onClose() {
    // ✅ cancel timer to avoid memory leaks
    try { timer.cancel(); } catch (_) {}
    super.onClose();
  }
}