import 'package:donorjunction/pages/certification/controller/certification_controller.dart';
import 'package:donorjunction/pages/certification/widget/certification_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Certification extends StatelessWidget {
  Certification({super.key});
  var certificationController = Get.put(CertificationController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar: AppBar(
            title: Text(
              "Certification",
              style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                  color: AppColors.primaryColor)),
            ),
          ),
          body: certificationController.isLoading.value
              ? const Loader()
              : certificationController.certificationList.isEmpty
                  ? Column(
                      children: [
                        SizedBox(
                          height: 60.h,
                        ),
                        Center(
                          child: Text(
                            "No certification list in your account.",
                            style: NeedFunction.fontstyle(TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 14.sp)),
                          ),
                        ),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(
                            height: 10.h,
                          ),
                          Column(
                            children: List.generate(
                                certificationController
                                    .certificationList.length, (index) {
                              return certifiContainer(
                                certificationController
                                    .certificationList[index],
                              );
                            }),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                        ],
                      ),
                    ),
        ));
  }
}
