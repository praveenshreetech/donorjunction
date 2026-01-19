import 'dart:io';

import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/post/model/all_post_model.dart';
import 'package:donorjunction/pages/post/model/new_post_model.dart';
import 'package:donorjunction/pages/userinfo/controller/user_controller.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PostController extends GetxController {
  var userconroller = Get.find<UserController>();
  RxList<PostData> allpost = <PostData>[].obs;
  Rx<DonorData> donor = DonorData().obs;
  RxBool isLoading = false.obs;
  RxString blood = 'Select blood group'.obs;
  RxString uploadimges = ''.obs;
  TextEditingController bloodunitcontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController dsccontroller = TextEditingController();
  TextEditingController datecontroller = TextEditingController();

  getAllPost() async {
    isLoading(true);
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    donor = await NeedFunction().getLoginUserDetails();
    var result = await NetworkHandler.get("${AppString.baseUrl}getMyPost/$id");
    userconroller.getAllpost();
    if (result['success']) {
      AllPostModel allPostModel = AllPostModel.fromJson(result);
      allpost.value = allPostModel.data ?? [];
      isLoading(false);
    } else {
      isLoading(false);
    }
  }

  pickImages() async {
    ImagePicker imagePicker = ImagePicker();

    XFile? images = await imagePicker.pickImage(source: ImageSource.gallery);

    if (images == null) {
      return;
    }
    uploadimges.value = images.path;
  }

  newPost() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    if (uploadimges.value == '') {
      NeedFunction.toastmsg("Select Image.");
    } else if (blood.value == 'Select blood group') {
      NeedFunction.toastmsg("Select blood group.");
    } else if (datecontroller.text.trim().isEmpty) {
      NeedFunction.toastmsg("Select Date.");
    } else if (bloodunitcontroller.text.trim().isEmpty) {
      NeedFunction.toastmsg("Enter how many units of blood you can need.");
    } else if (addresscontroller.text.trim().isEmpty) {
      NeedFunction.toastmsg("Enter full address.");
    } else {
      LatLng latLng = await NeedFunction()
          .getLocationInAddress(addresscontroller.text.trim());

      NewPostModel newPostModel = NewPostModel(
          p_id: "$id",
          blood_group: blood.value,
          images: File(uploadimges.value),
          valid_date: datecontroller.text.trim(),
          unit: bloodunitcontroller.text.trim(),
          description: dsccontroller.text.trim(),
          latitude: latLng.latitude.toString(),
          longitude: latLng.longitude.toString(),
          address: addresscontroller.text.trim());
      var result = await NetworkHandler.post(await newPostModel.tomap(),
          "${AppString.baseUrl}addBloodRequestPost");
      if (result['success']) {
        uploadimges.value = "";
        blood.value = "Select blood group";
        datecontroller.clear();
        bloodunitcontroller.clear();

        addresscontroller.clear();
        dsccontroller.clear();
        Get.back();
        getAllPost();
      } else {
        NeedFunction.toastmsg("Something went wrong. Please try again.");
      }
    }
  }

  @override
  void onInit() {
    getAllPost();
    super.onInit();
  }
}
