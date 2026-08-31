import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/certification/model/certificationmodel.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CertificationController extends GetxController {
  RxList<CertificationData> certificationList = <CertificationData>[].obs;
  RxBool isLoading = false.obs;

  getAllcertifi() async {
    try {
      isLoading(true);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var id = prefs.getString("id");
      var result = await NetworkHandler.get(
          "${AppString.baseUrl}getmyAllCertificate/$id");
      if (result['success']) {
        CertificationModel certificationModel =
            CertificationModel.fromJson(result);
        certificationList.value = certificationModel.data ?? [];
      } else {
        certificationList.value = [];
      }
    } catch (e) {
      print("Error fetching certificates: $e");
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    getAllcertifi();
    super.onInit();
  }
}
