import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/controller/post_view_conroller.dart';
import 'package:donorjunction/pages/post/model/post_req_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ReqPending extends StatefulWidget {
  const ReqPending(
      {super.key,
      required this.id,
      required this.controller,
      required this.postRequest});
  final String id;
  final PostViewConroller controller;
  final PostReq postRequest;

  @override
  State<ReqPending> createState() => _ReqPendingState();
}

class _ReqPendingState extends State<ReqPending> {
  @override
  void initState() {
    getdonor();
    super.initState();
  }

  getdonor() async {
    donor.value = await NeedFunction().getDonorDetails(widget.id);
  }

  Rx<DonorData> donor = DonorData().obs;

  @override
  Widget build(BuildContext context) {
    return Obx(() => donor.value.name == null
        ? Container()
        : widget.postRequest.status == 'request'
            ? Container(
                width: Get.width,
                height: 150.h,
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.lightTextColor),
                    borderRadius: BorderRadius.circular(30.r)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 50.w,
                              height: 50.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: donor.value.image == ''
                                        ? AssetImage(AppImages.userimage)
                                        : NetworkImage(NetworkHandler.buildImageUrl(
                                            'donors/${widget.id}/${donor.value.image}')),
                                    fit: BoxFit.cover),
                              ),
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  donor.value.name ?? "",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp),
                                  ),
                                ),
                                Text(
                                  "I am happy to donate...",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 10.sp,
                                        color: AppColors.lightTextColor),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            optionBtn(Icons.call, () async {
                              NeedFunction().makeCall(
                                widget.controller.logindonor.value
                                        .mobileNumber ??
                                    "",
                                donor.value.mobileNumber ?? "",
                              );
                            }),
                            SizedBox(
                              height: 5.h,
                            ),
                            optionBtn(Icons.message, () {
                              Get.toNamed(
                                AppRouters.chatpage,
                                arguments: [
                                  {"r_id": donor.value.id ?? ""},
                                  {"h_id": ""},
                                  {"image": donor.value.image ?? ""},
                                  {"name": donor.value.name ?? ""},
                                  {"number": donor.value.mobileNumber ?? ""},
                                ],
                              );
                            }),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              widget.controller.actionforReq(
                                  widget.postRequest.postId ?? "",
                                  widget.id,
                                  'rejected');
                            },
                            child: Container(
                              height: 45.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.r),
                                  border: Border.all(
                                      color: AppColors.primaryblock,
                                      width: 2.w)),
                              child: Center(
                                child: Text(
                                  "Didn't donate",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.sp),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 15.w,
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              widget.controller.actionforReq(
                                  widget.postRequest.postId ?? "",
                                  widget.id,
                                  'complete');
                            },
                            child: Container(
                              height: 45.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30.r),
                                  color: AppColors.primaryColor),
                              child: Center(
                                child: Text(
                                  "Donated",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.sp,
                                        color: AppColors.primarywhite),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
              )
            : reqComplete(donor.value));
  }
}

Widget optionBtn(IconData icon, VoidCallback ontap) {
  return GestureDetector(
    onTap: ontap,
    child: Container(
      width: 38,
      height: 29,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: AppColors.primaryColor),
      child: Icon(
        icon,
        color: AppColors.primarywhite,
        size: 18.sp,
      ),
    ),
  );
}

Widget reqComplete(DonorData donor) {
  return Container(
    width: Get.width,
    height: 74.h,
    padding: EdgeInsets.all(12.r),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(30.r),
      border: Border.all(color: AppColors.primaryGreen),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 50.w,
              height: 50.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                    image: donor.image == ''
                        ? AssetImage(AppImages.userimage)
                        : NetworkImage(NetworkHandler.buildImageUrl(
                            'donors/${donor.id}/${donor.image}')),
                    fit: BoxFit.cover),
              ),
            ),
            SizedBox(
              width: 5.w,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  donor.name ?? "",
                  style: NeedFunction.fontstyle(
                    TextStyle(fontWeight: FontWeight.w500, fontSize: 14.sp),
                  ),
                ),
                Text(
                  "Completed",
                  style: NeedFunction.fontstyle(
                    TextStyle(
                        fontWeight: FontWeight.w500,
                        fontSize: 10.sp,
                        color: AppColors.primaryGreen),
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          width: 30.w,
          height: 30.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primaryGreen, width: 3),
          ),
          child: Center(
            child: Icon(
              Icons.check,
              color: AppColors.primaryGreen,
              size: 20.sp,
            ),
          ),
        )
      ],
    ),
  );
}
