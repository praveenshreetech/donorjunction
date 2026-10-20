import 'dart:io';
import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/pages/user_detail_edit/model/update_model.dart';
import 'package:donorjunction/pages/userinfo/controller/user_controller.dart';
import 'package:donorjunction/values/needfunction.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserEditController extends GetxController {
  var usercontroller = Get.find<UserController>();
  Rx<DonorData> donor = DonorData().obs;
  TextEditingController namecontroller = TextEditingController();
  TextEditingController mailcontroller = TextEditingController();
  TextEditingController licensenumbercontroller = TextEditingController();
  TextEditingController addresscontroller = TextEditingController();
  TextEditingController pincodecontroller = TextEditingController();
  TextEditingController countrycontroller = TextEditingController();
  TextEditingController statecontroller = TextEditingController();
  TextEditingController citycontroller = TextEditingController();
  RxString blood = 'Select blood group'.obs;
  RxString orgImage = 'Image'.obs;
  RxBool namecheck = false.obs;
  RxString profileImg = ''.obs;
  RxBool emailcheck = false.obs;
  RxBool bloodcheck = false.obs;
  RxString dob = "Select date of birth".obs;
  RxString donationDate = "Last blood donation date".obs;
  RxString gender = 'Gender'.obs;
  RxString oldImage = ''.obs;
  RxBool adresscheck = false.obs;
  RxBool pinchcek = false.obs;

  pickOrgImage() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.image,
    );

    if (result != null) {
      File file = File(result.files.single.path!);
      orgImage.value = file.path.split('/').last;
      profileImg.value = file.path;
    } else {
      // User canceled the picker
    }
  }

  validcheck() {
    namecontroller.text.trim().length >= 4 ? namecheck(true) : namecheck(false);
    GetUtils.isEmail(mailcontroller.text.trim())
        ? emailcheck(true)
        : emailcheck(false);
    blood.value == 'Select blood group' ? bloodcheck(false) : bloodcheck(true);
    addresscontroller.text.trim().length >= 10
        ? adresscheck(true)
        : adresscheck(false);
    pincodecontroller.text.trim().length == 6
        ? pinchcek(true)
        : pinchcek(false);
  }

  orgRegistration() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    var id = preferences.getString('id');
    RxBool lat = false.obs;
    late LatLng latLng;

    String address1 = addresscontroller.text.trim().isEmpty
        ? ""
        : addresscontroller.text.trim();
    String address2 =
        "${citycontroller.text.trim()},${statecontroller.text.trim()},${countrycontroller.text.trim()}";
    String address3 = pincodecontroller.text.trim().isEmpty
        ? ""
        : pincodecontroller.text.trim();
    if (citycontroller.text.trim().isEmpty) {
      lat(false);
    } else {
      latLng = await NeedFunction()
          .getLocationInAddress('$address1,$address2,$address3');
      lat(true);
    }

    UpdateModel registraModel = UpdateModel(
        name: namecontroller.text.trim(),
        dob: dob.value == "Select date of birth" ? " " : dob.value,
        email: mailcontroller.text.trim(),
        gender: gender.value == "Gender" ? "" : gender.value,
        blood_group: donor.value.bloodGroup ?? "",
        last_donate: (donationDate.value == "Last blood donation date" ||
                donationDate.value == "Never Donated")
            ? ""
            : donationDate.value,
        address: '$address1,$address2,$address3',
        country: countrycontroller.text.trim().isEmpty
            ? ""
            : countrycontroller.text.trim(),
        state: statecontroller.text.trim().isEmpty
            ? ""
            : statecontroller.text.trim(),
        city: citycontroller.text.trim().isEmpty
            ? ""
            : citycontroller.text.trim(),
        oldimage: oldImage.value,
        latitude: lat.value ? latLng.latitude.toString() : "",
        donor_img: profileImg.value == '' ? null : File(profileImg.value),
        longitude: lat.value ? latLng.longitude.toString() : "",
        pincode: pincodecontroller.text.trim().isEmpty
            ? ""
            : pincodecontroller.text.trim());

    var result = await NetworkHandler.post(await registraModel.tomap(),
        "${AppString.baseUrl}update_my_detail/$id");

    if (result['success']) {
      NeedFunction.toastmsg('profile update successfully');
      usercontroller.getuserinfo();
      Get.back();
    } else {
      NeedFunction.toastmsg('Something went wrong. Please try again');
    }
  }

  setuserinfo() async {
    donor = await NeedFunction().getLoginUserDetails();
    orgImage.value =
        donor.value.image == "" ? "Image" : donor.value.image ?? "";
    oldImage.value = donor.value.image == "" ? "" : donor.value.image ?? "";

    namecontroller.text = donor.value.name ?? "";
    mailcontroller.text = donor.value.gmail ?? "";
    dob.value = donor.value.dateOfBirth ?? "";
    donationDate.value = (donor.value.lastDonate == null ||
            donor.value.lastDonate == "" ||
            donor.value.lastDonate == "0000-00-00")
        ? "Never Donated"
        : donor.value.lastDonate!;
    gender.value =
        donor.value.gender == "" ? "Gender" : donor.value.gender ?? "";
    countrycontroller.text = donor.value.country ?? "";
    statecontroller.text = donor.value.state ?? "";
    citycontroller.text = donor.value.city ?? "";
    addresscontroller.text = donor.value.address ?? "";
    pincodecontroller.text = donor.value.pinCode ?? "";
    validcheck();
  }

  @override
  void onInit() {
    setuserinfo();
    super.onInit();
  }
}
