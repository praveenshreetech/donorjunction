import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/certification/model/certificationmodel.dart';
import 'package:donorjunction/pages/post/model/all_post_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserController extends GetxController {
  RxInt totlepost = 0.obs;
  Rx<DonorData> donor = DonorData().obs;
  RxInt totledonot = 0.obs;
  RxList<CertificationData> certification = <CertificationData>[].obs;
  RxList<PostData> allpost = <PostData>[].obs;
  RxString userimage = ''.obs;
  RxString userid = ''.obs;

  getuserinfo() async {
    donor = await NeedFunction().getLoginUserDetails();
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userid.value = prefs.getString("id") ?? "";
    userimage.value = donor.value.image ?? "";
    getcertificate();
    getAllpost();
  }

  getcertificate() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    var result =
        await NetworkHandler.get("${AppString.baseUrl}getmyAllCertificate/$id");
    if (result['success']) {
      CertificationModel certificationModel =
          CertificationModel.fromJson(result);
      certification.value = certificationModel.data ?? [];
      totledonot.value = certification.length;
    }
  }

  getAllpost() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    var result = await NetworkHandler.get("${AppString.baseUrl}getMyPost/$id");
    if (result['success']) {
      AllPostModel allPostModel = AllPostModel.fromJson(result);

      allpost.value = allPostModel.data ?? [];
      totlepost.value = allpost.length;
    }
  }

  gotologin() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove("id");
    Get.offAllNamed(AppRouters.welcome);
  }

  @override
  void onInit() {
    getuserinfo();
    super.onInit();
  }
}
