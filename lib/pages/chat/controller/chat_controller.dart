import 'dart:async';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/chat/model/chat_send_model.dart';
import 'package:donorjunction/pages/chat/model/message_list_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ChatController extends GetxController {
  Rx<DonorData> donor = DonorData().obs;
  RxBool isLoading = false.obs;
  RxList<MessagesList> messagesList = <MessagesList>[].obs;
  TextEditingController messagecontroller = TextEditingController();
  late Timer timer;
  RxString rId = ''.obs;
  RxString hId = ''.obs;
  RxBool isHospital = false.obs;
  RxString image = ''.obs;
  RxString name = ''.obs;
  RxString number = ''.obs;

  getAllMSG() async {
    try {
      var loginDonorRx = await NeedFunction().getLoginUserDetails();
      if (loginDonorRx != null) {
        donor = loginDonorRx;
      }
      ChatsendModel chatsendModel = ChatsendModel(
          sid: "${donor.value.id}",
          rid: rId.value,
          sendertype: 'd',
          hid: hId.value,
          Ishopital: isHospital.value);
      var results = await NetworkHandler.post(
          chatsendModel.tomap(), '${AppString.chatURI}get_Messages');

      if (results['status'] == 200) {
        MessageLIstModel messageLIstModel = MessageLIstModel.fromJson(results);
        messagesList.value = messageLIstModel.data ?? [];
      } else {
        messagesList.value = [];
      }
    } catch (e) {
      print("ChatController getAllMSG Error: $e");
    } finally {
      isLoading(false);
    }
  }

  meassageCheck() async {
    timer =
        Timer.periodic(const Duration(seconds: 5), (Timer t) => getAllMSG());
  }

  sendmessage() async {
    String text = messagecontroller.text.trim();
    if (text.isEmpty) {
      NeedFunction.toastmsg("Please enter your message.");
      return;
    }
    try {
      messagecontroller.clear();
      ChatsendModel chatsendModel = ChatsendModel(
          sid: "${donor.value.id}",
          rid: rId.value,
          sendertype: 'd',
          message: text,
          hid: hId.value,
          Ishopital: isHospital.value);

      var results = await NetworkHandler.post(
          chatsendModel.tomap(), "${AppString.chatURI}chat_for_post_publisher");
      if (results['status'] == 200) {
        await getAllMSG();
      } else {
        NeedFunction.toastmsg('Something went wrong. Please try again.');
      }
    } catch (e) {
      print("ChatController sendmessage Error: $e");
      NeedFunction.toastmsg('Failed to send message. Please try again.');
    }
  }

  fetchReceiverDetails() async {
    if ((number.value == "" || number.value == "null") && rId.value.isNotEmpty) {
      if (!isHospital.value) {
        var rDonor = await NeedFunction().getDonorDetails(rId.value);
        if (rDonor != null && rDonor.mobileNumber != null) {
          number.value = rDonor.mobileNumber!;
        }
      }
    }
  }

  @override
  void onInit() {
    dynamic argumentData = Get.arguments;
    if (argumentData != null && argumentData is List && argumentData.length >= 5) {
      rId.value = argumentData[0]['r_id'] ?? '';
      hId.value = argumentData[1]['h_id'] ?? '';
      isHospital.value = (argumentData[1]['h_id'] != null && argumentData[1]['h_id'] != "") ? true : false;
      image.value = argumentData[2]['image'] ?? '';
      name.value = argumentData[3]['name'] ?? '';
      number.value = argumentData[4]['number'] ?? '';
    }
    fetchReceiverDetails();
    getAllMSG();
    meassageCheck();
    super.onInit();
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }
}
