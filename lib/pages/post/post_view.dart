import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/controller/post_view_conroller.dart';
import 'package:donorjunction/pages/post/widget/post_view_widget.dart';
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
                          height: 20.h,
                        ),
                        Container(
                          height: 200.h,
                          width: Get.width,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image: NetworkImage(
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
                                      padding:
                                          EdgeInsets.symmetric(vertical: 5.0.h),
                                      child: ReqPending(
                                        id: postviewcontroller
                                                .postReq[index].donorId ??
                                            "",
                                        controller: postviewcontroller,
                                        postRequest:
                                            postviewcontroller.postReq[index],
                                      ),
                                    );
                                  }),
                                ),
                              ),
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
