import 'package:donorjunction/pages/post/controller/post_controller.dart';
import 'package:donorjunction/pages/post/widget/new_post_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/btn.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class Addpost extends StatelessWidget {
  Addpost({super.key});
  var postcontroller = Get.find<PostController>();

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              postcontroller.uploadimges.value = "";
              postcontroller.blood.value = "Select blood group";
              postcontroller.datecontroller.clear();
              postcontroller.bloodunitcontroller.clear();

              postcontroller.addresscontroller.clear();
              postcontroller.dsccontroller.clear();
              Get.back();
            },
            child: Icon(
              Icons.arrow_back,
              color: AppColors.primaryblock,
            ),
          ),
          automaticallyImplyLeading: false,
          title: Text(
            "Post",
            style: NeedFunction.fontstyle(TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 18.sp,
                color: AppColors.primaryColor)),
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 10.h,
              ),
              imagepickerview(postcontroller),
              SizedBox(
                height: 10.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    Expanded(child: dropdown(postcontroller)),
                    SizedBox(width: 8.w),
                    Expanded(
                        child: postdatepick(
                            context, postcontroller.datecontroller))
                  ],
                ),
              ),
              postTextfield("How many units of blood do you need?",
                  postcontroller.bloodunitcontroller, TextInputType.number),
              postTextfield("Enter full address ",
                  postcontroller.addresscontroller, TextInputType.multiline),
              postTextfield("Description", postcontroller.dsccontroller,
                  TextInputType.multiline),
              SizedBox(
                height: 20.h,
              ),
              BTN(
                  ontap: () {
                    postcontroller.newPost();
                  },
                  name: 'Post',
                  bgcolor: AppColors.primaryColor),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
