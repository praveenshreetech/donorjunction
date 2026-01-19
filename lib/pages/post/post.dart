import 'package:donorjunction/pages/post/controller/post_controller.dart';
import 'package:donorjunction/pages/post/widget/post_widget.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Post extends StatelessWidget {
  Post({super.key});
  var postcontroller = Get.put(PostController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
          appBar: AppBar(
            title: Text(
              "Post",
              style: NeedFunction.fontstyle(TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.sp,
                  color: AppColors.primaryColor)),
            ),
            actions: [
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRouters.addpost);
                },
                child: Image.asset(
                  AppImages.addBlog,
                  width: 20.w,
                  height: 20.h,
                ),
              ),
              SizedBox(
                width: 20.w,
              )
            ],
          ),
          body: postcontroller.isLoading.value
              ? const Loader()
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(
                        height: 10.h,
                      ),
                      Column(
                        children: List.generate(postcontroller.allpost.length,
                            (index) {
                          return postContainer(postcontroller.allpost[index],
                              postcontroller.donor.value);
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
