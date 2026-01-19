import 'package:donorjunction/pages/blog/blog.dart';
import 'package:donorjunction/pages/home/home.dart';

import 'package:donorjunction/pages/userinfo/userinfo.dart';

import 'package:get/get.dart';

class BottomController extends GetxController {
  RxInt tapindex = 1.obs;
  RxList page = [
    Blog(),
    Home(),
    UserInfo(),
  ].obs;
}
