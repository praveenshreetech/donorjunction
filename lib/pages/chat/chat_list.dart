import 'package:donorjunction/pages/chat/controller/chat_list_controller.dart';
import 'package:donorjunction/pages/chat/widget/chat_widget.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/widgets/loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class ChatList extends StatelessWidget {
  ChatList({super.key});
  var chatlistController = Get.put(ChatListController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: chatListAppBar(),
      body: Obx(
        () => chatlistController.isloading.value
            ? const Loader()
            : Column(
                children: [
                  SizedBox(
                    height: 15.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 25.w),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              chatlistController.tabIndex.value = 1;
                            },
                            child: Container(
                              height: 50.h,
                              decoration: BoxDecoration(
                                color: chatlistController.tabIndex.value == 1
                                    ? AppColors.primaryColor
                                    : AppColors.primaryGrey,
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(15.r),
                                  bottomLeft: Radius.circular(15.r),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Donor",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                        color: AppColors.primarywhite),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 1.w,
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              chatlistController.tabIndex.value = 2;
                            },
                            child: Container(
                              height: 50.h,
                              decoration: BoxDecoration(
                                color: chatlistController.tabIndex.value == 2
                                    ? AppColors.primaryColor
                                    : AppColors.primaryGrey,
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(15.r),
                                  bottomRight: Radius.circular(15.r),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  "Hospital",
                                  style: NeedFunction.fontstyle(
                                    TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                        color: AppColors.primarywhite),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: chatlistController.tabIndex.value == 1
                          ? chatlistController.chatDonors.isEmpty
                              ? Column(
                                  children: [
                                    SizedBox(
                                      height: 60.h,
                                    ),
                                    Center(
                                      child: Text(
                                        "No chat list in your account.",
                                        style: NeedFunction.fontstyle(TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp)),
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: List.generate(
                                      chatlistController.chatDonors.length,
                                      (index) {
                                    bool isUnread = index <
                                            chatlistController.dChatList.length &&
                                        chatlistController
                                                .dChatList[index].unread ==
                                            1;
                                    return GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        Get.toNamed(
                                          AppRouters.chatpage,
                                          arguments: [
                                            {
                                              "r_id": chatlistController
                                                      .chatDonors[index].id ??
                                                  ""
                                            },
                                            {"h_id": ""},
                                            {
                                              "image": chatlistController
                                                      .chatDonors[index]
                                                      .image ??
                                                  ""
                                            },
                                            {
                                              "name": chatlistController
                                                      .chatDonors[index].name ??
                                                  ""
                                            },
                                            {
                                              "number": chatlistController
                                                      .chatDonors[index]
                                                      .mobileNumber ??
                                                  ""
                                            },
                                          ],
                                        )?.then((_) {
                                          chatlistController.getChatList(showLoader: false);
                                        });
                                      },
                                      child: chatListDonorContainer(
                                          chatlistController.chatDonors[index],
                                          isUnread: isUnread),
                                    );
                                  }),
                                )
                          : chatlistController.chatHospitals.isEmpty
                              ? Column(
                                  children: [
                                    SizedBox(
                                      height: 60.h,
                                    ),
                                    Center(
                                      child: Text(
                                        "No chat list in your account.",
                                        style: NeedFunction.fontstyle(TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14.sp)),
                                      ),
                                    ),
                                  ],
                                )
                              : Column(
                                  children: List.generate(
                                      chatlistController.chatHospitals.length,
                                      (index) {
                                    bool isUnread = index <
                                            chatlistController.hChatList.length &&
                                        chatlistController
                                                .hChatList[index].unread ==
                                            1;
                                    return GestureDetector(
                                      behavior: HitTestBehavior.opaque,
                                      onTap: () {
                                        Get.toNamed(
                                          AppRouters.chatpage,
                                          arguments: [
                                            {
                                              "r_id": chatlistController
                                                      .chatHospitals[index]
                                                      .id ??
                                                  ""
                                            },
                                            {
                                              "h_id": chatlistController
                                                      .chatHospitals[index]
                                                      .id ??
                                                  ""
                                            },
                                            {
                                              "image": chatlistController
                                                      .chatHospitals[index]
                                                      .hospitalImages ??
                                                  ""
                                            },
                                            {
                                              "name": chatlistController
                                                      .chatHospitals[index]
                                                      .hospitalName ??
                                                  ""
                                            },
                                            {
                                              "number": chatlistController
                                                      .chatHospitals[index]
                                                      .mobileNo ??
                                                  ""
                                            },
                                          ],
                                        )?.then((_) {
                                          chatlistController.getChatList(showLoader: false);
                                        });
                                      },
                                      child: chatListHospitalContainer(
                                          chatlistController
                                              .chatHospitals[index],
                                          isUnread: isUnread),
                                    );
                                  }),
                                ),
                    ),
                  )
                ],
              ),
      ),
    );
  }
}
