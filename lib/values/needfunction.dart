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
import 'package:url_launcher/url_launcher.dart';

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

  static DateTime? parseDateSafely(String? dateStr) {
    if (dateStr == null) return null;
    final trimmed = dateStr.trim();
    if (trimmed.isEmpty || trimmed.toLowerCase() == 'null') return null;

    final standard = DateTime.tryParse(trimmed);
    if (standard != null) return standard;

    const formats = [
      "MM-dd-yyyy",
      "dd-MM-yyyy",
      "yyyy-MM-dd",
      "MM/dd/yyyy",
      "dd/MM/yyyy",
      "yyyy/MM/dd",
      "dd-MM-yyyy HH:mm:ss",
      "yyyy-MM-dd HH:mm:ss",
    ];

    for (final fmt in formats) {
      try {
        return DateFormat(fmt).parseStrict(trimmed);
      } catch (_) {}
    }
    return null;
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

  bloodreadyImg(String? date) {
    final parsed = parseDateSafely(date);
    if (parsed == null) {
      return AppImages.ready;
    }
    final difference = DateTime.now().difference(parsed).inDays;
    return difference >= 90 ? AppImages.ready : AppImages.notready;
  }

  String bloodreadyStr(String? date) {
    final parsed = parseDateSafely(date);
    if (parsed == null) {
      return "Ready";
    }
    final difference = DateTime.now().difference(parsed).inDays;
    return difference >= 90 ? "Ready" : "NotReady";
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
    String cleanNumber = tonumber.replaceAll(RegExp(r'[^\d+]'), '').trim();
    if (cleanNumber.isEmpty) {
      toastmsg("Donor phone number is not available.");
      return;
    }
    try {
      if (usernumber.isNotEmpty) {
        NetworkHandler.call(
            "${AppString.baseUrl}connect_my_call/$usernumber/$cleanNumber");
      }
    } catch (_) {}

    try {
      final Uri callUri = Uri.parse('tel:$cleanNumber');
      if (await canLaunchUrl(callUri)) {
        await launchUrl(callUri);
      } else {
        await launchUrl(callUri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      toastmsg("Calling $cleanNumber...");
    }
  }

  getLocationInAddress(String address) async {
    List<Location> locations = await locationFromAddress(address);
    double lat = locations.first.latitude;
    double lon = locations.first.longitude;
    return LatLng(lat, lon);
  }

  String blogDate(String date) {
    try {
      final parsed = parseDateSafely(date);
      if (parsed != null) {
        return DateFormat('dd MMM').format(parsed);
      }
      return date;
    } catch (_) {
      return date;
    }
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
