// ignore_for_file: non_constant_identifier_names

class MobileNumberModel {
  final String mobile_number;

  MobileNumberModel({
    required this.mobile_number,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'mobile_number': mobile_number,
    };
  }
}

class OTPModel {
  final String mobile_number;
  final String otp;
  final String fcm_key;

  OTPModel({
    required this.mobile_number,
    required this.otp,
    required this.fcm_key,
  });
  Map<String, dynamic> tomap() {
    return <String, dynamic>{
      'mobile_number': mobile_number,
      'otp': otp,
      "fcm_key": fcm_key,
    };
  }
}
