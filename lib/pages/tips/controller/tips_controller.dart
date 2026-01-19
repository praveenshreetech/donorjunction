import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/tips/model/health_tips_model.dart';
import 'package:donorjunction/values/strings.dart';

import 'package:get/get.dart';

class TipsController extends GetxController {
  RxList<TipsData> allTips = <TipsData>[].obs;
  RxBool isLoading = false.obs;

  getAllTips() async {
    isLoading(true);
    var result = await NetworkHandler.get("${AppString.baseUrl}getAllTips");
    if (result['success']) {
      HealthTipsModel healthTipsModel = HealthTipsModel.fromJson(result);
      allTips.value = healthTipsModel.data ?? [];
      isLoading(false);
    } else {
      allTips.value = [];
      isLoading(false);
    }
  }

  @override
  void onInit() {
    getAllTips();
    super.onInit();
  }
}
