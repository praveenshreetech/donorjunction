import 'package:donorjunction/model/blood_req_modal.dart';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/model/hospital_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/blog/model/all_blog_model.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';

class BlogController extends GetxController {
  RxString uploadimges = ''.obs;
  RxList<BlogData> bloglist = <BlogData>[].obs;
  RxList<HospitalDetails> posthospitals = <HospitalDetails>[].obs;
  Rx<HospitalDetails> hospitalDetails = HospitalDetails().obs;
  Rx<DonorData> loginUser = DonorData().obs;

  RxBool isloading = false.obs;

  getAllBlog() async {
    isloading(true);
    var result = await NetworkHandler.get('${AppString.hBaseUrl}getAllPost');
    if (result['success']) {
      AllBlogModel blogModel = AllBlogModel.fromJson(result);
      bloglist.value = blogModel.data ?? [];
      posthospitals.clear();
      for (var i = 0; i < bloglist.length; i++) {
        getposthospital(bloglist[i].hospitalId ?? "");
      }
      isloading(false);
    } else {
      isloading(false);
    }
  }

  getposthospital(String id) async {
    var result = await NetworkHandler.get("${AppString.hBaseUrl}myDetails/$id");

    if (result['success']) {
      HospitalModel hospitalModel = HospitalModel.fromJson(result);
      posthospitals.add(hospitalModel.data!);
    } else {}
  }

  postinsert(String pid) async {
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
    getAllBlog();
    super.onInit();
  }
}
