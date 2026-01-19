import 'package:donorjunction/pages/notification/controller/notification_controller.dart';
import 'package:donorjunction/pages/notification/widget/notification_widget.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Notification extends StatelessWidget {
  Notification({super.key});
  var notificationController = Get.put(NotificationController());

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
        body: notificationController.isLoading.value
            ? const Loader()
            : SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      height: 10.h,
                    ),
                    Column(
                      children: List.generate(
                          notificationController.notificationList.length,
                          (index) {
                        return GestureDetector(
                          onTap: () {
                            notificationController.viewnotification(
                                notificationController.notificationList[index]);
                          },
                          child: notificationCondainer(
                              notificationController.notificationList[index]),
                        );
                      }),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
