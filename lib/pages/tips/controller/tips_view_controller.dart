import 'package:donorjunction/pages/tips/model/health_tips_model.dart';
import 'package:get/get.dart';

class TipsViewController extends GetxController {
  Rx<TipsData> tips = TipsData().obs;

  @override
  void onInit() {
    tips.value = Get.arguments['tips'];
    super.onInit();
  }
}
