import 'package:donorjunction/model/donor_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/values/colors.dart';
import 'package:donorjunction/values/images.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NeedFunction {
  DateTime? lastpressed;

  static fontstyle(TextStyle style) {
    return GoogleFonts.inter(textStyle: style);
  }

  static toastmsg(String msg) {
    return Fluttertoast.showToast(
        backgroundColor: AppColors.primaryColor,
        textColor: AppColors.primarywhite,
        gravity: ToastGravity.CENTER,
        msg: msg);
  }

  getLoginUserDetails() async {
    Rx<DonorData> donor = DonorData().obs;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    if (id != null) {
      var reslut =
          await NetworkHandler.get("${AppString.baseUrl}getDonorDet/$id");
      if (reslut['success']) {
        DonorModel donorModel = DonorModel.fromJson(reslut);
        donor.value = donorModel.data!;
        return donor;
      }
    }
  }

  bloodreadyImg(String date) {
    DateTime tempDate = DateFormat("MM-dd-yyyy").parse(date);

    final birthday = DateTime(tempDate.year, tempDate.month, tempDate.day);
    final date2 = DateTime.now();
    final difference = date2.difference(birthday).inDays;
    final pre = difference / 90 * 100;
    int redy = pre.round();

    return redy > 90 ? AppImages.ready : AppImages.notready;
  }

  bloodreadyStr(String date) {
    DateTime tempDate = DateFormat("MM-dd-yyyy").parse(date);
    final birthday = DateTime(tempDate.year, tempDate.month, tempDate.day);
    final date2 = DateTime.now();
    final difference = date2.difference(birthday).inDays;
    final pre = difference / 90 * 100;
    int redy = pre.round();
    return redy > 90 ? "Ready" : "NotReady";
  }

  getDonorDetails(String id) async {
    Rx<DonorData> donordata = DonorData().obs;
    var result =
        await NetworkHandler.get("${AppString.baseUrl}getDonorDet/$id");
    if (result['success']) {
      donordata.value = DonorData.fromJson(result['data']);
      return donordata.value;
    }
  }

  makeCall(String usernumber, String tonumber) async {
    var result = await NetworkHandler.call(
        "${AppString.baseUrl}connect_my_call/$usernumber/$tonumber");
    if (result['success']) {
    } else {}
  }

  getLocationInAddress(String address) async {
    List<Location> locations = await locationFromAddress(address);
    double lat = locations.first.latitude;
    double lon = locations.first.longitude;
    return LatLng(lat, lon);
  }

  String blogDate(String date) {
    DateTime parseDate = DateFormat("dd-MM-yyyy").parse(date);
    var inputDate = DateTime.parse(parseDate.toString());
    var outputFormat = DateFormat('dd MMM');
    var outputDate = outputFormat.format(inputDate);

    return outputDate;
  }

  Future<bool> gusetcheck() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var id = prefs.getString("id");
    if (id == "1") {
      return true;
    } else {
      return false;
    }
  }
}
