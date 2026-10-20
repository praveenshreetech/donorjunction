import 'dart:async';

import 'package:donorjunction/model/blood_req_modal.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/model/action_req_model.dart';
import 'package:donorjunction/pages/post/model/all_post_model.dart';
import 'package:donorjunction/pages/post/model/post_req_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';

class PostViewConroller extends GetxController {
  Rx<PostData> postdata = PostData().obs;
  RxList<PostReq> postReq = <PostReq>[].obs;
  RxBool isLoading = false.obs;
  RxBool isSendingReq = false.obs;
  RxBool hasSentRequest = false.obs;
  Rx<DonorData> logindonor = DonorData().obs;
  Rx<DonorData> publisherDonor = DonorData().obs;
  late Timer timer;

  getpostReq() async {
    var loginRes = await NeedFunction().getLoginUserDetails();
    if (loginRes != null) {
      logindonor = loginRes;
    }
    if (postdata.value.publisherId != null &&
        postdata.value.publisherId!.isNotEmpty) {
      var pDonor =
          await NeedFunction().getDonorDetails(postdata.value.publisherId!);
      if (pDonor != null) {
        publisherDonor.value = pDonor;
      }
    }
    var reslut = await NetworkHandler.get(
        "${AppString.baseUrl}getMypostRequestDetail/${postdata.value.id}");
    if (reslut != null && reslut['success'] == true) {
      PostReqModel postReqModel = PostReqModel.fromJson(reslut);
      postReq.value = postReqModel.data ?? [];
      hasSentRequest.value =
          postReq.any((req) => req.donorId == logindonor.value.id);
    }
  }

  sendDonateRequest() async {
    bool guest = await NeedFunction().gusetcheck();
    if (guest) {
      NeedFunction.toastmsg("You are in a guest account. Please log in.");
      return;
    }
    isSendingReq(true);
    BLoodReqModel bLoodReqModel = BLoodReqModel(
        p_id: postdata.value.id ?? "",
        d_id: logindonor.value.id ?? "",
        name: logindonor.value.name ?? "",
        mobile_number: logindonor.value.mobileNumber ?? "",
        blood_group: logindonor.value.bloodGroup ?? "");
    var result = await NetworkHandler.post(
        await bLoodReqModel.tomap(), "${AppString.baseUrl}donate_request");
    isSendingReq(false);
    if (result['status'] == 200 || result['success'] == true) {
      NeedFunction.toastmsg(
          "Your request to donate blood was sent successfully!");
      hasSentRequest.value = true;
      getpostReq();
    } else {
      NeedFunction.toastmsg("Something went wrong. Please try again.");
    }
  }

  actionforReq(String pId, String dID, String action) async {
    ActionReqModel actionReqModel =
        ActionReqModel(p_id: pId, d_id: dID, action: action);
    var results = await NetworkHandler.post(await actionReqModel.tomap(),
        "${AppString.baseUrl}actionforRequestedDonors");
    if (results['success']) {
      getpostReq();
    } else {
      NeedFunction.toastmsg('Something went wrong. Please try again.');
    }
  }

  checkReq() async {
    timer =
        Timer.periodic(const Duration(seconds: 5), (Timer t) => getpostReq());
  }

  @override
  void onClose() {
    timer.cancel();
    super.onClose();
  }

  @override
  void onInit() {
    postdata.value = Get.arguments['post'];
    checkReq();
    super.onInit();
  }
}
