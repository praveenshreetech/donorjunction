import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/controller/post_view_conroller.dart';
import 'package:donorjunction/pages/post/widget/post_view_widget.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class PostView extends StatelessWidget {
  PostView({super.key});
  var postviewcontroller = Get.put(PostViewConroller());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar: AppBar(
            title: Text(
              "Post Details",
              style: NeedFunction.fontstyle(
                TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16.sp,
                    color: AppColors.primaryColor),
              ),
            ),
          ),
          body: postviewcontroller.isLoading.value
              ? const Loader()
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10.h,
                        ),
                        // Publisher Contact Card
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15.r)),
                          child: Padding(
                            padding: EdgeInsets.all(12.r),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 22.r,
                                  backgroundImage: (postviewcontroller
                                                  .publisherDonor.value.image !=
                                              null &&
                                          postviewcontroller.publisherDonor
                                              .value.image!.isNotEmpty)
                                      ? NetworkImage(NetworkHandler.buildImageUrl(
                                          'donors/${postviewcontroller.publisherDonor.value.id}/${postviewcontroller.publisherDonor.value.image}'))
                                      : (postviewcontroller
                                                      .postdata.value.publisherImage !=
                                                  null &&
                                              postviewcontroller.postdata.value
                                                  .publisherImage!.isNotEmpty)
                                          ? NetworkImage(
                                              NetworkHandler.buildImageUrl(
                                                  'donors/${postviewcontroller.postdata.value.publisherId}/${postviewcontroller.postdata.value.publisherImage}'))
                                          : AssetImage(AppImages.userimage)
                                              as ImageProvider,
                                ),
                                SizedBox(width: 10.w),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        postviewcontroller
                                                .publisherDonor.value.name ??
                                            postviewcontroller.postdata.value
                                                .publisherName ??
                                            "Blood Request Publisher",
                                        style: NeedFunction.fontstyle(TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14.sp,
                                          color: AppColors.primaryblock,
                                        )),
                                      ),
                                      SizedBox(height: 2.h),
                                      Text(
                                        "Posted Blood Request",
                                        style: NeedFunction.fontstyle(TextStyle(
                                          fontWeight: FontWeight.w500,
                                          fontSize: 11.sp,
                                          color: AppColors.lightTextColor,
                                        )),
                                      ),
                                    ],
                                  ),
                                ),
                                // Contact buttons (Call & Chat) when viewing someone else's post
                                if (postviewcontroller.logindonor.value.id !=
                                    postviewcontroller
                                        .postdata.value.publisherId) ...[
                                  optionBtn(Icons.call, () async {
                                    String targetMobile = postviewcontroller
                                            .publisherDonor.value.mobileNumber ??
                                        postviewcontroller.postdata.value
                                            .publisherMobile ??
                                        "";
                                    if (targetMobile.isNotEmpty) {
                                      NeedFunction().makeCall(
                                        postviewcontroller.logindonor.value
                                                .mobileNumber ??
                                            "",
                                        targetMobile,
                                      );
                                    } else {
                                      NeedFunction.toastmsg(
                                          "Contact number not available.");
                                    }
                                  }),
                                  SizedBox(width: 8.w),
                                  optionBtn(Icons.message, () {
                                    String pubId = postviewcontroller
                                            .postdata.value.publisherId ??
                                        "";
                                    String pubName = postviewcontroller
                                            .publisherDonor.value.name ??
                                        postviewcontroller.postdata.value
                                            .publisherName ??
                                        "";
                                    String pubImg = postviewcontroller
                                            .publisherDonor.value.image ??
                                        postviewcontroller.postdata.value
                                            .publisherImage ??
                                        "";
                                    String pubNum = postviewcontroller
                                            .publisherDonor.value.mobileNumber ??
                                        postviewcontroller.postdata.value
                                            .publisherMobile ??
                                        "";
                                    Get.toNamed(
                                      AppRouters.chatpage,
                                      arguments: [
                                        {"r_id": pubId},
                                        {"h_id": ""},
                                        {"image": pubImg},
                                        {"name": pubName},
                                        {"number": pubNum},
                                      ],
                                    );
                                  }),
                                ],
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 15.h,
                        ),
                        Container(
                          height: 200.h,
                          width: Get.width,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.r),
                            image: DecorationImage(
                                image: (postviewcontroller.postdata.value.image ==
                                            null ||
                                        postviewcontroller.postdata.value.image ==
                                            "" ||
                                        postviewcontroller.postdata.value.image ==
                                            "null")
                                    ? AssetImage(AppImages.profileBg)
                                        as ImageProvider
                                    : NetworkImage(
                                        NetworkHandler.buildImageUrl(
                                            "donors/${postviewcontroller.postdata.value.publisherId}/${postviewcontroller.postdata.value.image}"),
                                      ),
                                fit: BoxFit.cover),
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Text(
                          "We need ${postviewcontroller.postdata.value.unit ?? ""} units of ${postviewcontroller.postdata.value.bloodGroup ?? ""} blood group ${postviewcontroller.postdata.value.validDate} .  ",
                          style: NeedFunction.fontstyle(TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 16.sp,
                          )),
                        ),
                        SizedBox(
                          height: 5.h,
                        ),
                        Text(
                          "${postviewcontroller.postdata.value.address ?? ""}  ${postviewcontroller.postdata.value.description ?? ""} ",
                          style: NeedFunction.fontstyle(TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 14.sp,
                          )),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),

                        // Action / Response Section:
                        // If viewer is NOT the post creator -> show Interested to Donate button
                        if (postviewcontroller.logindonor.value.id !=
                            postviewcontroller.postdata.value.publisherId) ...[
                          SizedBox(
                            width: Get.width,
                            height: 50.h,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    postviewcontroller.hasSentRequest.value
                                        ? AppColors.primaryGreen
                                        : AppColors.primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25.r),
                                ),
                              ),
                              onPressed: postviewcontroller.hasSentRequest.value
                                  ? null
                                  : () {
                                      postviewcontroller.sendDonateRequest();
                                    },
                              icon: Icon(
                                postviewcontroller.hasSentRequest.value
                                    ? Icons.check_circle
                                    : Icons.favorite,
                                color: AppColors.primarywhite,
                              ),
                              label: Text(
                                postviewcontroller.hasSentRequest.value
                                    ? "Request Sent to Donate"
                                    : "Interested to Donate Blood",
                                style: NeedFunction.fontstyle(TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.sp,
                                  color: AppColors.primarywhite,
                                )),
                              ),
                            ),
                          ),
                        ] else ...[
                          // If viewer IS the post creator -> show incoming donor responses
                          postviewcontroller.postReq.isEmpty
                              ? Column(
                                  children: [
                                    Text(
                                      "No donor has yet come forward to donate blood for your post.",
                                      style: NeedFunction.fontstyle(TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12.sp,
                                      )),
                                    ),
                                    Image.asset(
                                      AppImages.noReq,
                                    ),
                                  ],
                                )
                              : Obx(
                                  () => Column(
                                    children: List.generate(
                                        postviewcontroller.postReq.length,
                                        (index) {
                                      return Padding(
                                        padding: EdgeInsets.symmetric(
                                            vertical: 5.0.h),
                                        child: ReqPending(
                                          id: postviewcontroller
                                                  .postReq[index].donorId ??
                                              "",
                                          controller: postviewcontroller,
                                          postRequest: postviewcontroller
                                              .postReq[index],
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                        ],
                        SizedBox(
                          height: 15.h,
                        ),
                      ],
                    ),
                  ),
                ),
        ));
  }
}
