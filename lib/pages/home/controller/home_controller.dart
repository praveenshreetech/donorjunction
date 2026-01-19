import 'dart:async';

import 'package:donorjunction/api/an_background.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/notification/model/notification_model.dart';
import 'package:donorjunction/pages/tips/model/health_tips_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  RxBool isloading = false.obs;
  RxList<TipsData> tipsList = <TipsData>[].obs;
  RxList<NotificationData> notificationList = <NotificationData>[].obs;
  Rx<DonorData> userDetails = DonorData().obs;
  RxInt notiCount = 0.obs;
  late Timer timer;
  static const MethodChannel platform =
      MethodChannel('com.example.location_service');

  getAllBlog() async {
    isloading(true);
    userDetails = await NeedFunction().getLoginUserDetails();
    var result = await NetworkHandler.get('${AppString.baseUrl}getAllTips');

    if (result['success']) {
      HealthTipsModel healthTipsModel = HealthTipsModel.fromJson(result);
      tipsList.value = healthTipsModel.data ?? [];
      getAllNotification();
      isloading(false);
    } else {
      isloading(false);
    }
  }

  locationUpdate() async {
    platform.setMethodCallHandler(AnBackground().methodCallHandler);
    AnBackground().getLocation();
  }

  getAllNotification() async {
    notiCount.value = 0;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    var result =
        await NetworkHandler.get("${AppString.baseUrl}/getMyNotification/$id");
    if (result['success']) {
      NotificationModel notificationModel = NotificationModel.fromJson(result);
      notificationList.value = notificationModel.data ?? [];
      for (var i = 0; i < notificationList.length; i++) {
        if (notificationList[i].status == '0') {
          notiCount = notiCount + 1;
        }
      }
    } else {}
  }

  checkNotification() async {
    timer = Timer.periodic(
        const Duration(seconds: 5), (Timer t) => getAllNotification());
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    getAllBlog();
    checkNotification();
    locationUpdate();
    super.onInit();
  }
}
