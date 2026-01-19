import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/notification/controller/notification_view_controller.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/inserst_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

Widget donorpost(NotificationViewController conroller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 250.h,
            width: Get.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(
                    NetworkHandler.buildImageUrl(
                        "donors/${conroller.donordata.value.id}/${conroller.donorPost.value.image}"),
                  ),
                  fit: BoxFit.cover),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            'Hi ${conroller.loginUser.value.name}, Your nearby location needs someone for the ${conroller.donorPost.value.bloodGroup} blood group. If you can, please help.',
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Details : ${conroller.donorPost.value.description}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Address : ${conroller.donorPost.value.address}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    String mapurl =
                        'https://www.google.com/maps/search/?api=1&query=${conroller.donorPost.value.latitude},${conroller.donorPost.value.longitude}';
                    Share.share(
                      'Your nearby location needs someone with a ${conroller.donorPost.value.bloodGroup} blood group. \nContact person number: ${conroller.donordata.value.mobileNumber} \nLocation: $mapurl\nIf you are a new user, download the app: https://play.google.com/store/apps/details?id=com.userjunction',
                    );
                  },
                  child: Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Center(
                      child: Text(
                        "Share  ",
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppColors.primarywhite),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.dialog(Dialog(
                      backgroundColor: Colors.transparent,
                      child: InserstDialog(
                        ontap: () {
                          conroller.insertdonorpost(
                              conroller.donorPost.value.id ?? "");
                          Get.back();
                        },
                      ),
                    ));
                  },
                  child: Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Center(
                      child: Text(
                        "Quick Donate ",
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppColors.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 60.h,
          ),
        ],
      ),
    ),
  );
}

Widget hospitalPost(NotificationViewController conroller) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 15.w),
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 250.h,
            width: Get.width,
            decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(
                    NetworkHandler.buildImageUrl(
                        "/${conroller.hospitalDetails.value.id}/${conroller.blogdata.value.image}"),
                  ),
                  fit: BoxFit.cover),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            'Hi ${conroller.loginUser.value.name}, Your nearby location, ${conroller.hospitalDetails.value.hospitalName}${conroller.hospitalDetails.value.category}, arranged for a blood camp.',
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Camp Date : ${conroller.blogdata.value.campDate}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Contact Number : ${conroller.blogdata.value.contactNo}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Details : ${conroller.blogdata.value.title} ${conroller.blogdata.value.description}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
          Text(
            "Address : ${conroller.hospitalDetails.value.address}",
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16.sp,
              ),
            ),
          ),
          SizedBox(
            height: 30.h,
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    String mapurl =
                        'https://www.google.com/maps/search/?api=1&query=${conroller.hospitalDetails.value.latitude},${conroller.hospitalDetails.value.longitude}';
                    Share.share(
                      'Hi Your nearby location, ${conroller.hospitalDetails.value.hospitalName}${conroller.hospitalDetails.value.category}, arranged for a blood camp. \nContact person number: ${conroller.blogdata.value.contactNo} \nLocation: $mapurl\nIf you are a new user, download the app: https://play.google.com/store/apps/details?id=com.userjunction',
                    );
                  },
                  child: Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                        color: AppColors.primaryColor,
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Center(
                      child: Text(
                        "Share  ",
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppColors.primarywhite),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 10.w,
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Get.dialog(Dialog(
                      backgroundColor: Colors.transparent,
                      child: InserstDialog(
                        ontap: () {
                          conroller.inserthospitalpost(
                              conroller.blogdata.value.id ?? "");
                          Get.back();
                        },
                      ),
                    ));
                  },
                  child: Container(
                    height: 40.h,
                    decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColors.primaryColor,
                        ),
                        borderRadius: BorderRadius.circular(10.r)),
                    child: Center(
                      child: Text(
                        "Quick Donate ",
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.w500,
                              fontSize: 14.sp,
                              color: AppColors.primaryColor),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 60.h,
          )
        ],
      ),
    ),
  );
}
