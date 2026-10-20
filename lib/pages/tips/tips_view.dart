import 'package:donorjunction/pages/tips/controller/tips_view_controller.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class TipsView extends StatelessWidget {
  TipsView({super.key});
  var tipsviewcontroller = Get.put(TipsViewController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Health Tips",
          style: NeedFunction.fontstyle(TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16.sp,
              color: AppColors.primaryColor)),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 15.h),
            
            // Tip Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12.r),
              child: Image.network(
                "${AppString.tipsUrl}${tipsviewcontroller.tips.value.image}",
                width: 140.w,
                height: 140.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 140.w,
                    height: 140.h,
                    color: AppColors.primarywhite,
                    child: Icon(Icons.broken_image, size: 80.w, color: Colors.grey),
                  );
                },
              ),
            ),
            
            SizedBox(height: 15.h),
            
            // Title Box (Positioned cleanly below the image)
            Container(
              width: Get.width,
              margin: EdgeInsets.symmetric(horizontal: 18.w),
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 15.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                border: Border.all(
                  color: AppColors.primaryColor,
                  width: 2.w,
                ),
              ),
              child: Center(
                child: Text(
                  tipsviewcontroller.tips.value.title ?? "",
                  textAlign: TextAlign.center,
                  style: NeedFunction.fontstyle(
                    TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                        color: AppColors.primaryColor),
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 20.h),
            
            // Description Text
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Text(
                tipsviewcontroller.tips.value.description ?? "",
                textAlign: TextAlign.justify,
                style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15.sp,
                  height: 1.5,
                )),
              ),
            ),
            
            SizedBox(height: 25.h),
          ],
        ),
      ),
    );
  }
}
