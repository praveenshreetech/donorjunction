import 'package:donorjunction/pages/chat/controller/chat_controller.dart';
import 'package:donorjunction/pages/chat/widget/chat_widget.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ChatPage extends StatelessWidget {
  ChatPage({super.key});
  var chatcontroller = Get.put(ChatController());

  @override
  Widget build(BuildContext context) {
    return PopScope(
      child: Obx(
        () => Scaffold(
          extendBody: true,
          appBar: chatAppBar(
              chatcontroller.rId.value,
              chatcontroller.image.value,
              chatcontroller.isHospital.value,
              chatcontroller.name.value,
              chatcontroller.number.value,
              chatcontroller.donor.value.mobileNumber ?? ""),
          body: Container(
            width: Get.width,
            height: Get.height,
            padding: EdgeInsets.symmetric(horizontal: 23.w, vertical: 10.h),
            color: AppColors.bgColor.withValues(alpha: 0.5),
            child: Column(
              children: [
                chatcontroller.messagesList.isEmpty
                    ? Expanded(
                        child: Center(
                          child: Text(
                            "No messages yet.",
                            style: NeedFunction.fontstyle(TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 14.sp,
                                color: AppColors.primaryColor)),
                          ),
                        ),
                      )
                    : Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: List.generate(
                                chatcontroller.messagesList.length, (index) {
                              return messageWidget(
                                  chatcontroller.messagesList[index],
                                  chatcontroller.hId.value != '',
                                  chatcontroller.donor.value.id ?? "");
                            }),
                          ),
                        ),
                      ),
                chatBox(chatcontroller.messagecontroller, () {
                  chatcontroller.sendmessage();
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
