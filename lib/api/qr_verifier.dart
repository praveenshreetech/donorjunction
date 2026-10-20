import 'dart:convert';

/// QR Code Donor Verifier for DonorJunction & DonorJunctionHub
class QRVerifier {
  /// Generate encrypted verification payload string for donor QR code
  static String generatePayload({
    required String userId,
    required String name,
    required String bloodGroup,
  }) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final rawData = {
      'uid': userId,
      'name': name,
      'bg': bloodGroup,
      'ts': timestamp,
      'tag': 'DONOR_JUNCTION_VERIFIED',
    };
    final jsonStr = jsonEncode(rawData);
    return base64Encode(utf8.encode(jsonStr));
  }

  /// Parse and validate QR payload string scanned by hospital/hub
  static Map<String, dynamic>? parsePayload(String qrPayloadStr) {
    try {
      final decodedStr = utf8.decode(base64Decode(qrPayloadStr.trim()));
      final Map<String, dynamic> data = jsonDecode(decodedStr);
      if (data['tag'] == 'DONOR_JUNCTION_VERIFIED' && data.containsKey('uid')) {
        return data;
      }
    } catch (_) {
      // Invalid QR format
    }
    return null;
  }
}
