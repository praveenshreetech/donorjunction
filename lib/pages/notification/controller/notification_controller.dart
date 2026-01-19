import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/home/controller/home_controller.dart';
import 'package:donorjunction/pages/notification/model/notification_model.dart';
import 'package:donorjunction/routers/routers.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationController extends GetxController {
  RxList<NotificationData> notificationList = <NotificationData>[].obs;
  RxBool isLoading = false.obs;
  var homecontroller = Get.put(HomeController());

  getAllNotification() async {
    isLoading(true);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    var result =
        await NetworkHandler.get("${AppString.baseUrl}/getMyNotification/$id");
    if (result['success']) {
      NotificationModel notificationModel = NotificationModel.fromJson(result);
      notificationList.value = notificationModel.data ?? [];
      isLoading(false);
    } else {
      isLoading(false);
    }
  }

  viewnotification(NotificationData notification) async {
    await NetworkHandler.get(
        "${AppString.baseUrl}viewMyNotification/${notification.id}/${notification.postId}");

    if (notification.status == '0') {
      homecontroller.notiCount = homecontroller.notiCount - 1;
    }
    Get.toNamed(AppRouters.notificationview, arguments: {'noti': notification});
  }

  @override
  void onInit() {
    getAllNotification();
    super.onInit();
  }
}
