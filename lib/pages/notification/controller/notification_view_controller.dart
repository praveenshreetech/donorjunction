import 'package:donorjunction/model/blood_req_modal.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/model/hospital_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/blog/model/all_blog_model.dart';
import 'package:donorjunction/pages/notification/model/notification_model.dart';
import 'package:donorjunction/pages/notification/model/view_notification_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';

class NotificationViewController extends GetxController {
  Rx<NotificationData> notificationData = NotificationData().obs;
  Rx<DonorData> donordata = DonorData().obs;
  Rx<DonorData> loginUser = DonorData().obs;
  Rx<NotificationDeatil> donorPost = NotificationDeatil().obs;
  RxBool anerror = false.obs;
  RxBool isLoading = false.obs;
  Rx<HospitalDetails> hospitalDetails = HospitalDetails().obs;
  Rx<BlogData> blogdata = BlogData().obs;

  getnotificationdetail() async {
    isLoading(true);
    loginUser = await NeedFunction().getLoginUserDetails();
    if (notificationData.value.publisher == "hospital") {
      gteblog();
      getHopspitalDetails();
    } else {
      getpostdonor();
      getdonorpost();
    }
  }

  getdonorpost() async {
    var result = await NetworkHandler.get(
        "${AppString.baseUrl}viewMyNotification/${notificationData.value.id}/${notificationData.value.postId}");
    if (result['success']) {
      NotificationViewModel notificationViewModel =
          NotificationViewModel.fromJson(result);
      donorPost.value = notificationViewModel.data!;
      anerror(false);
      isLoading(false);
    } else {
      anerror(true);
      isLoading(false);
    }
  }

  getpostdonor() async {
    var result = await NetworkHandler.get(
        "${AppString.baseUrl}post_to_donor_detail/${notificationData.value.postId}");
    if (result['success']) {
      DonorModel donorModel = DonorModel.fromJson(result);
      donordata.value = donorModel.data!;
    }
  }

  insertdonorpost(String pid) async {
    loginUser = await NeedFunction().getLoginUserDetails();
    BLoodReqModel bLoodReqModel = BLoodReqModel(
        p_id: pid,
        d_id: loginUser.value.id ?? "",
        name: loginUser.value.name ?? "",
        mobile_number: loginUser.value.mobileNumber ?? "",
        blood_group: loginUser.value.bloodGroup ?? "");
    var result = await NetworkHandler.post(
        await bLoodReqModel.tomap(), "${AppString.baseUrl}donate_request");
    if (result['status'] == 200) {
      NeedFunction.toastmsg("Your request was sent successfully.");
    } else {
      NeedFunction.toastmsg("Something went wrong. Please try again.");
    }
  }

  getHopspitalDetails() async {
    var result = await NetworkHandler.get(
        "${AppString.hBaseUrl}post_to_hospital_detail/${notificationData.value.postId}");
    if (result['success']) {
      HospitalModel hospitalModel = HospitalModel.fromJson(result);
      hospitalDetails.value = hospitalModel.data!;
    }
  }

  gteblog() async {
    var result = await NetworkHandler.get(
        "${AppString.hBaseUrl}getPostDet/${notificationData.value.postId}");
    if (result['success']) {
      blogdata.value = BlogData.fromJson(result['data']);
      anerror(false);
      isLoading(false);
    } else {
      anerror(true);
      isLoading(false);
    }
  }

  inserthospitalpost(String pid) async {
    loginUser = await NeedFunction().getLoginUserDetails();
    BLoodReqModel bLoodReqModel = BLoodReqModel(
        p_id: pid,
        d_id: loginUser.value.id ?? "",
        name: loginUser.value.name ?? "",
        mobile_number: loginUser.value.mobileNumber ?? "",
        blood_group: loginUser.value.bloodGroup ?? "");
    var result = await NetworkHandler.post(
        await bLoodReqModel.tomap(), "${AppString.hBaseUrl}donate_requests");
    if (result['status'] == 200) {
      NeedFunction.toastmsg("Your request was sent successfully.");
    } else {
      NeedFunction.toastmsg("Something went wrong. Please try again.");
    }
  }

  @override
  void onInit() {
    notificationData.value = Get.arguments['noti'];
    getnotificationdetail();
    super.onInit();
  }
}
