import 'dart:async';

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
  Rx<DonorData> logindonor = DonorData().obs;
  late Timer timer;

  getpostReq() async {
    logindonor = await NeedFunction().getLoginUserDetails();
    var reslut = await NetworkHandler.get(
        "${AppString.baseUrl}getMypostRequestDetail/${postdata.value.id}");
    PostReqModel postReqModel = PostReqModel.fromJson(reslut);
    postReq.value = postReqModel.data ?? [];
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
