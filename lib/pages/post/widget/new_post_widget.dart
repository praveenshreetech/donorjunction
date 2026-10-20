import 'dart:io';
import 'package:donorjunction/pages/post/controller/post_controller.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

Widget imagepickerview(PostController postconroller) {
  return Container(
    height: Get.width / 1.8,
    width: Get.width,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.r),
    ),
    child: Obx(
      () => Stack(
        children: [
          postconroller.uploadimges.value == ''
              ? Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0.w),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        color: Colors.grey.withValues(alpha: 0.2)),
                  ),
                )
              : Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.0.w),
                  width: Get.width,
                  height: 250.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.r),
                    color: Colors.grey.withValues(alpha: 0.2),
                    image: DecorationImage(
                      image: FileImage(
                        File(postconroller.uploadimges.value),
                      ),
                    ),
                  ),
                ),
          // Swiper(
          //     itemCount: blogcontroller.blogimages.length,
          //     layout: SwiperLayout.TINDER,
          //     itemWidth: Get.width,
          //     itemHeight: 225.h,
          //     onIndexChanged: (value) {
          //       blogcontroller.picterindex.value = value;
          //     },
          //     itemBuilder: (context, index) {
          //       return Container(
          //         decoration: BoxDecoration(
          //           borderRadius: BorderRadius.circular(10.r),
          //           image: DecorationImage(
          //               image: FileImage(
          //                 File(blogcontroller.blogimages[index].path),
          //               ),
          //               fit: BoxFit.fill),
          //         ),
          //       );
          //     },
          //   ),
          Positioned(
              top: 15.h,
              left: 25.w,
              child: circleBtn(
                  () => postconroller.pickImages(), AppImages.addimage)),
          // Positioned(
          //     top: 55.h,
          //     left: 25.w,
          //     child: circleBtn(() {}, AppImages.editimage)),
          // Positioned(
          //   top: 20.h,
          //   right: 30.w,
          //   child: blogcontroller.blogimages.isEmpty
          //       ? Container()
          //       : Container(
          //           width: 30.w,
          //           height: 20.h,
          //           decoration: BoxDecoration(
          //               borderRadius: BorderRadius.circular(10.r),
          //               color: AppColors.primaryblock.withOpacity(0.7)),
          //           child: Center(
          //             child: Text(
          //               "${blogcontroller.picterindex.value + 1} / ${blogcontroller.blogimages.length}",
          //               style: NeedFunction.fontstyle(TextStyle(
          //                   fontWeight: FontWeight.w400,
          //                   fontSize: 8.sp,
          //                   color: AppColors.primarywhite)),
          //             ),
          //           ),
          //         ),
          // ),
        ],
      ),
    ),
  );
}

Widget circleBtn(VoidCallback ontap, String image) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      width: 40.w,
      height: 40.h,
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          blurRadius: 5.r,
        )
      ], shape: BoxShape.circle, color: AppColors.primarywhite),
      child: Center(
        child: Image.asset(
          image,
          width: 25.w,
          height: 25.h,
        ),
      ),
    ),
  );
}

Widget dropdown(PostController postcontroller) {
  return Card(
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.containerColor.withValues(alpha: 0.2),
      ),
      height: 45.h,
      alignment: AlignmentDirectional.center,
      child: Obx(
        () => DropdownButtonFormField(
            isExpanded: true,
            alignment: AlignmentDirectional.center,
            icon: const Visibility(
                visible: false, child: Icon(Icons.arrow_downward)),
            style: NeedFunction.fontstyle(
              TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 13.sp,
                  color: AppColors.primaryblock),
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            initialValue: postcontroller.blood.value,
            items: AppString.organizationcategory
                .map((item) => DropdownMenuItem(
                      value: item,
                      child: Text(
                        item.toString(),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: NeedFunction.fontstyle(
                          TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13.sp,
                              color: AppColors.primaryblock),
                        ),
                      ),
                    ))
                .toList(),
            onChanged: (type) {
              postcontroller.blood.value = type.toString();
            }),
      ),
    ),
  );
}

Widget postdatepick(BuildContext context, TextEditingController controller) {
  return Card(
    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
        color: AppColors.containerColor.withValues(alpha: 0.2),
      ),
      height: 45.h,
      child: TextFormField(
        textAlign: TextAlign.center,
        readOnly: true,
        style: NeedFunction.fontstyle(
          TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.primaryblock,
              fontSize: 14.sp),
        ),
        controller: controller,
        decoration: InputDecoration(
            border: InputBorder.none,
            hintText: 'Date',
            hintStyle: NeedFunction.fontstyle(
              TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryblock,
                  fontSize: 14.sp),
            )),
        onTap: () async {
          DateTime? datepick = await showDatePicker(
            context: context,
            firstDate: DateTime.now(),
            lastDate: DateTime(2050),
            builder: (context, child) {
              return Theme(
                data: Theme.of(context).copyWith(
                  colorScheme: ColorScheme.light(
                    primary: AppColors.primaryColor,
                    onPrimary: AppColors.primarywhite,
                    onSurface: AppColors.textColor,
                  ),
                  textButtonTheme: TextButtonThemeData(
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primaryColor,
                    ),
                  ),
                ),
                child: child!,
              );
            },
          );
          if (datepick != null) {
            controller.text = DateFormat('dd-MM-yyyy').format(datepick);
          }
        },
      ),
    ),
  );
}

Widget postTextfield(
    String hit, TextEditingController controller, TextInputType inputtype) {
  return Container(
    width: Get.width,
    margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
    padding: EdgeInsets.all(10.r),
    height: 60.h,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.r),
      border: Border.all(color: AppColors.lightTextColor, width: 0.5),
    ),
    child: TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      controller: controller,
      keyboardType: inputtype,
      style: NeedFunction.fontstyle(
        TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hit,
        hintStyle: NeedFunction.fontstyle(
          TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
              color: AppColors.lightTextColor),
        ),
      ),
    ),
  );
}

Widget descriptionWidget(
  String hit,
  TextEditingController controller,
) {
  return Container(
    width: Get.width,
    margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
    padding: EdgeInsets.all(10.r),
    child: TextFormField(
      onTapOutside: (event) {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      controller: controller,
      keyboardType: TextInputType.multiline,
      style: NeedFunction.fontstyle(
        TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
        ),
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: hit,
        hintStyle: NeedFunction.fontstyle(
          TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 12.sp,
              color: AppColors.lightTextColor),
        ),
      ),
    ),
  );
}
