import 'package:donorjunction/pages/certification/model/certificationmodel.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget certifiContainer(CertificationData data) {
  return GestureDetector(
    onTap: () {
      Get.toNamed(AppRouters.certificationview, arguments: {'c_id': data.id});
    },
    child: Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      width: Get.width,
      height: 70.h,
      decoration: BoxDecoration(color: AppColors.containerColor),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            AppImages.licenseDoc,
            width: 35.w,
            height: 35.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "blood donation certificate",
                style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                  fontSize: 14.sp,
                )),
              ),
              Text(
                "IssueDate : ${data.issueDate}",
                style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w500,
                  color: AppColors.primaryColor,
                  fontSize: 12.sp,
                )),
              ),
            ],
          ),
          SizedBox(
            width: 01.w,
          )
        ],
      ),
    ),
  );
}
