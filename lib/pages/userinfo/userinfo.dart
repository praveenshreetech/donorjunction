import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/userinfo/controller/user_controller.dart';
import 'package:donorjunction/pages/userinfo/userwidget.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class UserInfo extends StatelessWidget {
  UserInfo({super.key});
  var userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        width: Get.width,
        height: Get.height,
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(
                AppImages.profileBg,
              ),
              fit: BoxFit.fill),
        ),
        child: userController.userid.value == "1"
            ? guestlogin(userController)
            : Column(
                children: [
                  SizedBox(
                    height: 60.h,
                  ),
                  Container(
                    width: 100.w,
                    height: 100.h,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 60.r,
                          backgroundColor: AppColors.primaryGreen,
                          foregroundColor: AppColors.primaryGreen,
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: CircleAvatar(
                              radius: 50.r,
                              backgroundImage:
                                  userController.userimage.value == ""
                                      ? AssetImage(AppImages.userimage)
                                      : NetworkImage(
                                          NetworkHandler.buildImageUrl(
                                              "donors/${userController.donor.value.id}/${userController.userimage.value}"),
                                        ),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 0.w,
                          top: 15,
                          child: GestureDetector(
                            onTap: () {
                              Get.toNamed(AppRouters.useredit);
                            },
                            child: Icon(
                              Icons.edit,
                              size: 25.sp,
                              color: AppColors.primarywhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Text(
                    "${userController.donor.value.name}",
                    style: NeedFunction.fontstyle(
                      TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18.sp,
                          color: AppColors.primaryblock),
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              countCard(AppImages.infoCard1,
                                  "${userController.totlepost.value}", "Post"),
                              SizedBox(
                                width: 20.w,
                              ),
                              countCard(
                                  AppImages.infoCard2,
                                  "${userController.totledonot.value}",
                                  "Donations"),
                            ],
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          btnInfo(AppImages.donor, 'Post', () async {
                            bool guset = await NeedFunction().gusetcheck();
                            if (guset) {
                              NeedFunction.toastmsg(
                                  "You are in a guest account. Please log in. ");
                            } else {
                              Get.toNamed(AppRouters.post);
                            }
                          }),
                          btnInfo(AppImages.licenseDoc, 'Certification', () {
                            Get.toNamed(AppRouters.certification);
                          }),
                          btnInfo(AppImages.chat, 'Chat', () {
                            Get.toNamed(AppRouters.chatlist);
                          }),
                          btnInfoIcon(Icons.settings_outlined, "Settings", () {
                            Get.toNamed(AppRouters.setting);
                          })
                        ],
                      ),
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
