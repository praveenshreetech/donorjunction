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
        centerTitle: true,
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
            SizedBox(
              height: 2.h,
            ),
            SizedBox(
              width: Get.width,
              height: 200.h,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: Get.width,
                    height: 100.h,
                    margin: EdgeInsets.symmetric(horizontal: 15.w),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 2.w,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        tipsviewcontroller.tips.value.title ?? "",
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18.sp,
                              color: AppColors.primaryColor),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -10.h,
                    child: Image.network(
                      "${AppString.tipsUrl}${tipsviewcontroller.tips.value.image}",
                      width: 100.w,
                      height: 110.h,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: AppColors.primarywhite,
                          child: Icon(Icons.broken_image, size: 100.w, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.w),
              child: Text(
                tipsviewcontroller.tips.value.description ?? "",
                textAlign: TextAlign.justify,
                style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                )),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    );
  }
}
