import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/map_view/map_controller.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

Widget donorCenterPopup(DonorData donor, DonorData logindonor) {
  final bloodGroup = donor.bloodGroup ?? "";
  final name = donor.name ?? "Donor";
  final location = "${donor.city ?? ""}, ${donor.state ?? ""}".trim();

  return Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
    elevation: 8,
    backgroundColor: AppColors.primarywhite,
    child: Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      width: 310.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  bloodGroup,
                  style: TextStyle(
                    color: AppColors.primarywhite,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => Get.back(),
                child: Icon(Icons.close, color: AppColors.primaryGrey, size: 24.sp),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          CircleAvatar(
            radius: 40.r,
            backgroundImage: donor.image == null || donor.image!.isEmpty
                ? AssetImage(AppImages.userimage) as ImageProvider
                : NetworkImage(NetworkHandler.buildImageUrl("donors/${donor.id}/${donor.image}")),
          ),
          SizedBox(height: 10.h),
          Text(
            name,
            style: NeedFunction.fontstyle(
              TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18.sp,
                color: AppColors.primaryblock,
              ),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 5.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.location_on, size: 16.sp, color: AppColors.primaryColor),
              SizedBox(width: 4.w),
              Flexible(
                child: Text(
                  location.isEmpty ? "Location Not Available" : location,
                  style: NeedFunction.fontstyle(
                    TextStyle(fontSize: 13.sp, color: AppColors.lightTextColor),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _actionIconButton(
                icon: Icons.chat_bubble,
                label: "Chat",
                color: AppColors.primaryColor,
                onTap: () {
                  Get.back();
                  Get.toNamed(
                    AppRouters.chatpage,
                    arguments: [
                      {"r_id": donor.id ?? ""},
                      {"h_id": ""},
                      {"image": donor.image ?? ""},
                      {"name": donor.name ?? ""},
                      {"number": donor.mobileNumber ?? ""},
                    ],
                  );
                },
              ),
              _actionIconButton(
                icon: Icons.share,
                label: "Share",
                color: Colors.blueAccent,
                onTap: () {
                  String mapurl = (donor.latitude != null && donor.longitude != null)
                      ? 'https://www.google.com/maps/search/?api=1&query=${donor.latitude},${donor.longitude}'
                      : location;
                  Share.share(
                    '🩸 Blood Donor Details:\nName: $name\nBlood Group: $bloodGroup\nLocation: $location\nMap: $mapurl',
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _actionIconButton({
  required IconData icon,
  required String label,
  required Color color,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        CircleAvatar(
          radius: 24.r,
          // ignore: deprecated_member_use
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color, size: 22.sp),
        ),
        SizedBox(height: 5.h),
        Text(
          label,
          style: NeedFunction.fontstyle(
            TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600, color: AppColors.primaryblock),
          ),
        ),
      ],
    ),
  );
}

Widget userBottomBar(DonorData donor, DonorData logindonor) {
  return SizedBox(
    height: 150.h,
    width: Get.width,
    child: Stack(
      children: [
        Positioned(
          bottom: 0,
          child: Container(
            height: 180.h,
            width: Get.width,
            decoration: BoxDecoration(
              color: AppColors.primarywhite,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10.r),
                topRight: Radius.circular(10.r),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  width: 130.w,
                  height: 130.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.r),
                    ),
                    image: DecorationImage(
                        image: donor.image == ""
                            ? AssetImage(AppImages.userimage)
                            : NetworkImage(
                                NetworkHandler.buildImageUrl(
                                    "donors/${donor.id}/${donor.image}"),
                              ),
                        fit: BoxFit.cover),
                  ),
                ),
                SizedBox(
                  width: 15.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 30.h,
                    ),
                    Text(
                      donor.name ?? " ",
                      style: NeedFunction.fontstyle(
                        TextStyle(fontWeight: FontWeight.w700, fontSize: 16.sp),
                      ),
                    ),
                    Text(
                      "${donor.city},${donor.country!.split(' ').last.toString()}",
                      style: NeedFunction.fontstyle(
                        TextStyle(fontWeight: FontWeight.w400, fontSize: 13.sp),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 50.w,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Container(
                      width: 50.w,
                      height: 60.h,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryColor),
                      child: Center(
                        child: Text(
                          donor.bloodGroup ?? "",
                          style: NeedFunction.fontstyle(TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.sp,
                              color: AppColors.primarywhite)),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        // Positioned(
        //   top: 10.h,
        //   left: 45.w,
        //   right: 45.w,
        //   child: Container(
        //     width: 200.w,
        //     height: 50.h,
        //     decoration: BoxDecoration(color: AppColors.primaryColor),
        //   ),
        // ),
        // Positioned(
        //     left: 30.w,
        //     top: 0.h,
        //     child: donorCRLBTN(AppColors.primaryColor, AppImages.call, () {
        //       NeedFunction().makeCall(
        //           logindonor.mobileNumber ?? "", donor.mobileNumber ?? "");
        //     })),
        // Positioned(
        //     right: 30.w,
        //     top: 0.h,
        //     child: donorCRLBTN(AppColors.primaryblock, AppImages.msg, () {
        //       Get.toNamed(
        //         AppRouters.chatpage,
        //         arguments: [
        //           {"r_id": donor.id ?? ""},
        //           {"h_id": ""},
        //           {"image": donor.image ?? ""},
        //           {"name": donor.name ?? ""},
        //           {"number": donor.mobileNumber ?? ""},
        //         ],
        //       );
        //     })),
      ],
    ),
  );
}

Widget donorCRLBTN(Color bgcolor, String imgage, VoidCallback ontap) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      width: 70.w,
      height: 70.h,
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.primarywhite, width: 7.w),
          shape: BoxShape.circle,
          color: bgcolor),
      child: Center(
        child: Image.asset(
          imgage,
          width: 40.w,
          height: 40.h,
        ),
      ),
    ),
  );
}

Widget placelist(List list, MapController controller) {
  return Container(
    width: Get.width,
    decoration: BoxDecoration(color: AppColors.primarywhite),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        list.length,
        (index) {
          return ListTile(
            onTap: () {
              controller.placeController.text = list[index]['description'];
              controller.scarchAdreess(list[index]['description']);
              controller.placelist.clear();
            },
            title: Text(
              list[index]['description'],
              style: NeedFunction.fontstyle(
                TextStyle(fontWeight: FontWeight.w600, fontSize: 14.sp),
              ),
            ),
          );
        },
      ),
    ),
  );
}
