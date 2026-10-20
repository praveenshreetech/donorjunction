import 'package:donorjunction/api/compatibility_engine.dart';
import 'package:share_plus/share_plus.dart';

/// Multi-Channel Emergency Broadcast Helper for DonorJunction
class BroadcastHelper {
  /// Format a comprehensive SOS Emergency message
  static String formatEmergencyMessage({
    required String bloodGroup,
    required String units,
    required String address,
    required String contactMobile,
    required String urgency,
    double? latitude,
    double? longitude,
  }) {
    final compatibleGroups = BloodCompatibilityEngine.getCompatibleDonors(bloodGroup).join(', ');
    final mapUrl = (latitude != null && longitude != null)
        ? 'https://www.google.com/maps/search/?api=1&query=$latitude,$longitude'
        : address;

    return '''
🚨 URGENT BLOOD SOS ALERT [$urgency] 🚨
🩸 Needed Blood Group: $bloodGroup ($units Units)
✅ Compatible Donors: $compatibleGroups
📍 Hospital / Location: $address
🗺️ Google Maps: $mapUrl
📞 Emergency Contact: $contactMobile

Help save a life! Please forward to your network or open DonorJunction app to respond.
''';
  }

  /// Trigger system share dialog
  static Future<void> shareSOS({
    required String bloodGroup,
    required String units,
    required String address,
    required String contactMobile,
    String urgency = 'HIGH URGENCY',
    double? latitude,
    double? longitude,
  }) async {
    final message = formatEmergencyMessage(
      bloodGroup: bloodGroup,
      units: units,
      address: address,
      contactMobile: contactMobile,
      urgency: urgency,
      latitude: latitude,
      longitude: longitude,
    );
    await Share.share(message);
  }
}
