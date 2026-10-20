import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/model/all_post_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

Widget postContainer(PostData data, DonorData donordata) {
  return GestureDetector(
    onTap: () {
      Get.toNamed(AppRouters.postview, arguments: {'post': data});
    },
    child: Container(
      height: 300.h,
      width: Get.width,
      margin: EdgeInsets.symmetric(horizontal: 30.w, vertical: 5.h),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
      child: Stack(
        children: [
          Container(
            height: 300.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 10.h,
                  child: Container(
                    width: 300.w,
                    height: 340.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      image: DecorationImage(
                          image: (data.image == null ||
                                  data.image == "" ||
                                  data.image == "null")
                              ? AssetImage(AppImages.profileBg) as ImageProvider
                              : NetworkImage(
                                  NetworkHandler.buildImageUrl(
                                      "donors/${data.publisherId ?? donordata.id}/${data.image}"),
                                ),
                          fit: BoxFit.cover),
                    ),
                  ),
                ),
                Positioned(
                  top: 20.h,
                  left: 20.w,
                  right: 20.w,
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 15.r,
                        backgroundImage: (data.publisherImage != null &&
                                data.publisherImage != "" &&
                                data.publisherImage != "null")
                            ? NetworkImage(NetworkHandler.buildImageUrl(
                                'donors/${data.publisherId}/${data.publisherImage}'))
                            : (donordata.image == "" || donordata.image == null
                                ? AssetImage(AppImages.userimage) as ImageProvider
                                : NetworkImage(NetworkHandler.buildImageUrl(
                                    'donors/${donordata.id}/${donordata.image}'))),
                      ),
                      SizedBox(
                        width: 5.w,
                      ),
                      SizedBox(
                        width: 100.w,
                        child: Text(
                          "${(data.publisherName != null && data.publisherName!.isNotEmpty) ? data.publisherName : donordata.name} ",
                          style: NeedFunction.fontstyle(
                            TextStyle(
                                shadows: [Shadow(blurRadius: 5.r)],
                                fontWeight: FontWeight.bold,
                                fontSize: 10.sp,
                                color: AppColors.primarywhite),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 20.h,
                  right: 20.w,
                  child: GestureDetector(
                    onTap: () {
                      String mapurl =
                          'https://www.google.com/maps/search/?api=1&query=${data.latitude},${data.longitude}';
                      String mobile = (data.publisherMobile != null &&
                              data.publisherMobile!.isNotEmpty)
                          ? data.publisherMobile!
                          : (donordata.mobileNumber ?? "");
                      Share.share(
                        'Your nearby location needs someone with a ${data.bloodGroup} blood group. \nContact person number: $mobile \nLocation: $mapurl\nIf you are a new user, download the app: https://play.google.com/store/apps/details?id=com.userjunction',
                      );
                    },
                    child: Container(
                      width: 30.w,
                      height: 30.h,
                      padding: EdgeInsets.all(5.r),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primarywhite),
                      child: Image.asset(
                        AppImages.share,
                        color: AppColors.primaryblock,
                        width: 30.w,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: -10,
                  child: Container(
                    height: 120.h,
                    width: 300.w,
                    padding:
                        EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      color: AppColors.primaryColor.withValues(alpha: 0.63),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "We need ${data.unit} units of ${data.bloodGroup} blood group ${data.validDate} .  ",
                          style: NeedFunction.fontstyle(
                            TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                                color: AppColors.primarywhite),
                          ),
                        ),
                        SizedBox(
                          height: 8.h,
                        ),
                        Text(
                          "${data.address}",
                          style: NeedFunction.fontstyle(
                            TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                                color: AppColors.primarywhite),
                          ),
                          textAlign: TextAlign.justify,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          "${data.description}",
                          style: NeedFunction.fontstyle(
                            TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: 12.sp,
                                color: AppColors.primarywhite),
                          ),
                          textAlign: TextAlign.justify,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
