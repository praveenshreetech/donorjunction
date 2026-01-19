import 'package:donorjunction/pages/tips/controller/tips_controller.dart';
import 'package:donorjunction/pages/tips/widget/tips_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Tips extends StatelessWidget {
  Tips({super.key});
  var tipscontroller = Get.put(TipsController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            centerTitle: true,
            title: Text(
              "Health Tips",
              style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: AppColors.primaryColor)),
            ),
          ),
          body: tipscontroller.isLoading.value
              ? const Loader()
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 10.sp,
                      ),
                      Column(
                        children: List.generate(tipscontroller.allTips.length,
                            (index) {
                          return tipsContainer(tipscontroller.allTips[index]);
                        }),
                      ),
                      SizedBox(
                        height: 10.sp,
                      ),
                    ],
                  ),
                ),
        ));
  }
}
