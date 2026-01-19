// ignore_for_file: non_constant_identifier_names

class FcmModel {
  final String address;
  final String country;
  final String state;
  final String city;
  final String latitude;
  final String longitude;
  final String pincode;
  final String fcm_key;
  final String donor_id;

  FcmModel(
      {required this.address,
      required this.country,
      required this.state,
      required this.city,
      required this.latitude,
      required this.longitude,
      required this.pincode,
      required this.donor_id,
      required this.fcm_key});

  Future<Map<String, dynamic>> tomap() async {
    return <String, dynamic>{
      'donor_id': donor_id,
      'fcm_key': fcm_key,
      'address': address,
      'country': country,
      'state': state,
      "city": city,
      'latitude': latitude,
      'longitude': longitude,
      'pin_code': pincode
    };
  }
}
