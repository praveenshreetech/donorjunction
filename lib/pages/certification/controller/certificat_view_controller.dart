import 'package:donorjunction/values/colors.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CertificatViewController extends GetxController {
  late final WebViewController controller;
  RxString id = ''.obs;
  RxInt pross = 0.obs;

  loadview() async {
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.primarywhite)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {},
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (error) {},
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(
          "https://shreetechhub.com/demosite/donorjunction/api/donor/certificateDownload/$id"));
  }

  @override
  void onInit() {
    id.value = Get.arguments['c_id'];
    loadview();
    super.onInit();
  }
}
