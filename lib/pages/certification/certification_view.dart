import 'package:donorjunction/pages/certification/controller/certificat_view_controller.dart';
import 'package:donorjunction/values/colors.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

// ignore: must_be_immutable
class CertificationView extends StatelessWidget {
  CertificationView({super.key});
  var viewcontroller = Get.put(CertificatViewController());

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primarywhite,
      width: Get.width,
      height: Get.height,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 150.h,
            ),
            Expanded(
                child: WebViewWidget(controller: viewcontroller.controller)),
          ],
        ),
      ),
    );
  }
}
