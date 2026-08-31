import 'package:donorjunction/pages/tips/model/health_tips_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

Widget tipsContainer(TipsData tips) {
  return GestureDetector(
    onTap: () {
      Get.toNamed(AppRouters.tipsview, arguments: {'tips': tips});
    },
    child: Card(
      margin: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
      shadowColor: AppColors.primaryblock,
      child: Container(
        width: Get.width,
        height: 70.h,
        padding: EdgeInsets.all(10.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.network(
              "${AppString.tipsUrl}${tips.image}",
              width: 50.w,
              height: 50.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.broken_image, size: 50.w, color: Colors.grey);
              },
            ),
            SizedBox(
              width: 150.w,
              child: Text(
                tips.title ?? "",
                textAlign: TextAlign.left,
                style: NeedFunction.fontstyle(
                    TextStyle(fontWeight: FontWeight.bold, fontSize: 13.sp)),
              ),
            ),
            SizedBox(
              width: 10.w,
            ),
          ],
        ),
      ),
    ),
  );
}
