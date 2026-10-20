/// Blood Compatibility Engine for DonorJunction & DonorJunctionHub
class BloodCompatibilityEngine {
  /// Map of recipient blood group to compatible donor blood groups
  static final Map<String, List<String>> _compatibilityMap = {
    'A+': ['A+', 'A-', 'O+', 'O-'],
    'A-': ['A-', 'O-'],
    'B+': ['B+', 'B-', 'O+', 'O-'],
    'B-': ['B-', 'O-'],
    'O+': ['O+', 'O-'],
    'O-': ['O-'],
    'AB+': ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'],
    'AB-': ['AB-', 'A-', 'B-', 'O-'],
  };

  /// Map of donor blood group to compatible recipient blood groups
  static final Map<String, List<String>> _donationMap = {
    'A+': ['A+', 'AB+'],
    'A-': ['A+', 'A-', 'AB+', 'AB-'],
    'B+': ['B+', 'AB+'],
    'B-': ['B+', 'B-', 'AB+', 'AB-'],
    'O+': ['O+', 'A+', 'B+', 'AB+'],
    'O-': ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'], // Universal Donor
    'AB+': ['AB+'],
    'AB-': ['AB+', 'AB-'],
  };

  /// Get compatible donor blood groups for a given recipient blood group
  static List<String> getCompatibleDonors(String recipientBloodGroup) {
    final cleanGroup = recipientBloodGroup.trim().toUpperCase();
    return _compatibilityMap[cleanGroup] ?? [cleanGroup];
  }

  /// Get compatible recipient blood groups for a given donor blood group
  static List<String> getCompatibleRecipients(String donorBloodGroup) {
    final cleanGroup = donorBloodGroup.trim().toUpperCase();
    return _donationMap[cleanGroup] ?? [cleanGroup];
  }

  /// Check if donor blood type is compatible with recipient blood type
  static bool isCompatible({required String donor, required String recipient}) {
    final compatibleDonors = getCompatibleDonors(recipient);
    return compatibleDonors.contains(donor.trim().toUpperCase());
  }

  /// Get badge text for special blood groups
  static String getSpecialTag(String bloodGroup) {
    final cleanGroup = bloodGroup.trim().toUpperCase();
    if (cleanGroup == 'O-') return 'Universal Donor';
    if (cleanGroup == 'AB+') return 'Universal Recipient';
    return '';
  }
}
