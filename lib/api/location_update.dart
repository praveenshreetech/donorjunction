import 'package:donorjunction/model/fcm_upload_model.dart';
import 'package:donorjunction/networkhendler/network_hendler.dart';
import 'package:donorjunction/values/strings.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocationUpdate {
  RxString lat = ''.obs;
  RxString lon = ''.obs;
  RxString address = ''.obs;
  RxString pincode = ''.obs;
  RxString state = ''.obs;
  RxString country = ''.obs;
  RxString city = ''.obs;

  locationupdate(LatLng latLng) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String id = prefs.getString("id") ?? "";
    lat.value = latLng.latitude.toString();
    lon.value = latLng.longitude.toString();
    List<Placemark> placemarks =
        await placemarkFromCoordinates(latLng.latitude, latLng.longitude);
    address.value =
        "${placemarks[0].subThoroughfare},${placemarks[1].street},${placemarks[1].locality},${placemarks[1].thoroughfare},${placemarks[2].locality},${placemarks[1].administrativeArea},${placemarks[1].country},${placemarks[1].postalCode}.";
    pincode.value = "${placemarks[1].postalCode}";
    state.value = "${placemarks[1].administrativeArea}";
    country.value = "${placemarks[1].country}";
    city.value = "${placemarks[2].locality}";
    FcmModel fcmModel = FcmModel(
        address: address.value,
        country: country.value,
        state: state.value,
        city: city.value,
        latitude: lat.value,
        longitude: lon.value,
        pincode: pincode.value,
        donor_id: id,
        fcm_key: "");

    if (id == "" || id == "1") {
    } else {
      await NetworkHandler.post(await fcmModel.tomap(),
          "${AppString.baseUrl}update_fcm_location_det");
    }
  }
}
