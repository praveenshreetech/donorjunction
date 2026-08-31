import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/tips/model/health_tips_model.dart';
import 'package:donorjunction/values/strings.dart';

import 'package:get/get.dart';

class TipsController extends GetxController {
  RxList<TipsData> allTips = <TipsData>[].obs;
  RxBool isLoading = false.obs;

  getAllTips() async {
    try {
      isLoading(true);
      var result = await NetworkHandler.get("${AppString.baseUrl}getAllTips");
      if (result['success']) {
        HealthTipsModel healthTipsModel = HealthTipsModel.fromJson(result);
        allTips.value = healthTipsModel.data ?? [];
      } else {
        allTips.value = [];
      }
    } catch (e) {
      print("Error fetching tips: $e");
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    getAllTips();
    super.onInit();
  }
}
