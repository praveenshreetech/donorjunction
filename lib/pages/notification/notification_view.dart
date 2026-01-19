import 'package:donorjunction/pages/notification/controller/notification_view_controller.dart';
import 'package:donorjunction/pages/notification/widget/notification_view_widget.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class NotificationView extends StatelessWidget {
  NotificationView({super.key});
  var notificationviewcontroller = Get.put(NotificationViewController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
          appBar: AppBar(
            title: Text(
              "Notification",
              style: NeedFunction.fontstyle(
                TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
              ),
            ),
          ),
          body: notificationviewcontroller.isLoading.value
              ? const Loader()
              : notificationviewcontroller.anerror.value
                  ? Container()
                  : notificationviewcontroller
                              .notificationData.value.publisher ==
                          "hospital"
                      ? hospitalPost(notificationviewcontroller)
                      : donorpost(notificationviewcontroller)),
    );
  }
}
