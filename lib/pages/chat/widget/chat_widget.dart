import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/model/hospital_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/chat/model/message_list_model.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

AppBar chatListAppBar() {
  return AppBar(
    title: Text(
      'Chat',
      style: NeedFunction.fontstyle(
          TextStyle(fontWeight: FontWeight.w600, fontSize: 16.sp)),
    ),
  );
}

Widget chatListDonorContainer(DonorData data, {bool isUnread = false}) {
  return Container(
    color: Colors.transparent,
    width: Get.width,
    padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 50.w,
          height: 50.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
                image: data.image == ''
                    ? AssetImage(AppImages.userimage)
                    : NetworkImage(NetworkHandler.buildImageUrl(
                        "donors/${data.id}/${data.image}")),
                fit: BoxFit.cover),
          ),
        ),
        SizedBox(
          width: 15.w,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 5.h,
              ),
              Text(
                data.name ?? "",
                style: NeedFunction.fontstyle(
                    TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp)),
              ),
              SizedBox(
                height: 2.h,
              ),
              Text(
                data.city ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.lightTextColor),
                ),
              ),
            ],
          ),
        ),
        if (isUnread)
          Container(
            width: 12.r,
            height: 12.r,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
      ],
    ),
  );
}

Widget chatListHospitalContainer(HospitalDetails data, {bool isUnread = false}) {
  return Container(
    color: Colors.transparent,
    width: Get.width,
    padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 15.h),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 50.w,
          height: 50.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
                image: NetworkImage(NetworkHandler.buildImageUrl(
                    "${data.id}/${data.hospitalImages}")),
                fit: BoxFit.cover),
          ),
        ),
        SizedBox(
          width: 15.w,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 5.h,
              ),
              Text(
                data.hospitalName ?? "",
                style: NeedFunction.fontstyle(
                    TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp)),
              ),
              SizedBox(
                height: 2.h,
              ),
              Text(
                data.category ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 10.sp,
                      color: AppColors.lightTextColor),
                ),
              ),
            ],
          ),
        ),
        if (isUnread)
          Container(
            width: 12.r,
            height: 12.r,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
            ),
          ),
      ],
    ),
  );
}

AppBar chatAppBar(String id, String image, bool isHospital, String name,
    String number, String dNumber) {
  return AppBar(
    backgroundColor: AppColors.primarywhite,
    title: Row(
      children: [
        Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(
                image: isHospital
                    ? NetworkImage(NetworkHandler.buildImageUrl("$id/$image"))
                    : image == ''
                        ? AssetImage(AppImages.userimage)
                        : NetworkImage(
                            NetworkHandler.buildImageUrl("donors/$id/$image")),
                fit: BoxFit.cover),
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: NeedFunction.fontstyle(
                  TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp)),
            ),
            SizedBox(
              height: 2.h,
            ),
          ],
        )
      ],
    ),
    actions: [
      GestureDetector(
        onTap: () {
          NeedFunction().makeCall(dNumber, number);
        },
        child: Icon(
          Icons.call_outlined,
          color: AppColors.primaryColor,
          size: 25.sp,
        ),
      ),
      SizedBox(
        width: 15.w,
      )
    ],
  );
}

Widget messageWidget(
    MessagesList message, bool isHospital, String loginuserid) {
  return isHospital ? hospitalchat(message) : donorchat(message, loginuserid);
}

Widget donorchat(MessagesList message, String loginuserid) {
  return message.senderId == loginuserid
      ? Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            width: Get.width / 2.2,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
                bottomLeft: Radius.circular(10.r),
              ),
            ),
            child: Center(
              child: Text(
                message.message ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                      color: AppColors.primarywhite),
                ),
              ),
            ),
          ),
        )
      : Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            width: Get.width / 2.2,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.primarywhite,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
                bottomLeft: Radius.circular(10.r),
              ),
            ),
            child: Center(
              child: Text(
                message.message ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                      color: AppColors.primaryblock),
                ),
              ),
            ),
          ),
        );
}

Widget hospitalchat(MessagesList message) {
  return message.senderType == "d"
      ? Align(
          alignment: Alignment.centerRight,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            width: Get.width / 2.2,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
                bottomLeft: Radius.circular(10.r),
              ),
            ),
            child: Center(
              child: Text(
                message.message ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                      color: AppColors.primarywhite),
                ),
              ),
            ),
          ),
        )
      : Align(
          alignment: Alignment.centerLeft,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 10.h),
            width: Get.width / 2.2,
            padding: EdgeInsets.all(10.r),
            decoration: BoxDecoration(
              color: AppColors.primarywhite,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(10.r),
                bottomRight: Radius.circular(10.r),
                bottomLeft: Radius.circular(10.r),
              ),
            ),
            child: Center(
              child: Text(
                message.message ?? "",
                style: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 12.sp,
                      color: AppColors.primaryblock),
                ),
              ),
            ),
          ),
        );
}

Widget chatBox(TextEditingController textcontroller, VoidCallback ontap) {
  return Container(
    height: 60.h,
    width: Get.width,
    padding: EdgeInsets.all(10.r),
    decoration: const BoxDecoration(color: Colors.transparent),
    child: Row(
      children: [
        Expanded(
          child: Container(
            height: 50.h,
            padding: EdgeInsets.all(15.r),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.r),
                color: AppColors.primarywhite),
            child: TextFormField(
              onTapOutside: (event) {
                FocusManager.instance.primaryFocus?.unfocus();
              },
              controller: textcontroller,
              keyboardType: TextInputType.text,
              style: NeedFunction.fontstyle(
                TextStyle(
                    fontWeight: FontWeight.normal,
                    fontSize: 12.sp,
                    color: AppColors.primaryblock),
              ),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: 'Message ',
                hintStyle: NeedFunction.fontstyle(
                  TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 12.sp,
                      color: AppColors.lightTextColor),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 12.w,
        ),
        GestureDetector(
          onTap: ontap,
          child: Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: AppColors.primaryColor),
            child: Center(
              child: Image.asset(
                AppImages.send,
                width: 25.w,
                height: 25.h,
              ),
            ),
          ),
        )
      ],
    ),
  );
}
