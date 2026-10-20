import 'package:donorjunction/pages/home/controller/home_controller.dart';
import 'package:donorjunction/pages/home/widget/homewidget.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/mapfunction.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Home extends StatelessWidget {
  Home({super.key});
  var homecontroller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Container(
          color: AppColors.primarywhite,
          child: Column(
            children: [
              SizedBox(
                height: 30.h,
              ),
              homecontroller.isloading.value
                  ? Container()
                  : topBar(homecontroller.userDetails.value,
                      homecontroller.notiCount.value),
              homecontroller.isloading.value
                  ? Container()
                  : slider(homecontroller.tipsList),
              SizedBox(
                height: 30.h,
              ),
              Expanded(
                child: Container(
                  width: Get.width,
                  color: AppColors.lightTextColor.withValues(alpha: 0.3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 25.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          categoryContainer(() {
                            Get.toNamed(AppRouters.tips);
                          }, AppImages.healthy, 'Health Tips'),
                          categoryContainer(() async {
                            bool guset = await NeedFunction().gusetcheck();
                            if (guset) {
                              NeedFunction.toastmsg(
                                  "You are in a guest account. Please log in. ");
                            } else {
                              Get.toNamed(AppRouters.chatlist);
                            }
                          }, AppImages.chat, 'Chat'),
                          categoryContainer(() async {
                            bool guset = await NeedFunction().gusetcheck();
                            if (guset) {
                              NeedFunction.toastmsg(
                                  "You are in a guest account. Please log in. ");
                            } else {
                              bool onlocation =
                                  await Mapfunction().onLocation();
                              if (onlocation) {
                                Get.toNamed(AppRouters.mapview);
                              }
                            }
                          }, AppImages.finddonor, 'Find Donor'),
                        ],
                      ),
                      SizedBox(
                        height: 30.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          categoryContainer(() async {
                            bool guset = await NeedFunction().gusetcheck();
                            if (guset) {
                              NeedFunction.toastmsg(
                                  "You are in a guest account. Please log in.");
                            } else {
                              Get.toNamed(AppRouters.post);
                            }
                          }, AppImages.donor, 'Post'),
                          categoryContainer(() async {
                            bool guset = await NeedFunction().gusetcheck();
                            if (guset) {
                              NeedFunction.toastmsg(
                                  "You are in a guest account. Please log in.");
                            } else {
                              Get.toNamed(AppRouters.certification);
                            }
                          }, AppImages.licenseDoc, 'Certification'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
