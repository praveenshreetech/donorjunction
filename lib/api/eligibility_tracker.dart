/// Donation Eligibility Tracker for DonorJunction
class EligibilityTracker {
  /// Standard cooldown period between whole blood donations (in days)
  static const int cooldownDays = 90;

  /// Calculate days remaining until next eligible blood donation
  static int getDaysRemaining(DateTime? lastDonationDate) {
    if (lastDonationDate == null) return 0;
    final nextEligibleDate = lastDonationDate.add(const Duration(days: cooldownDays));
    final now = DateTime.now();
    final difference = nextEligibleDate.difference(now).inDays;
    return difference > 0 ? difference : 0;
  }

  /// Check if the donor is eligible to donate today
  static bool isEligible(DateTime? lastDonationDate) {
    return getDaysRemaining(lastDonationDate) <= 0;
  }

  /// Get status label string
  static String getStatusLabel(DateTime? lastDonationDate) {
    if (lastDonationDate == null) return 'Eligible to Donate';
    final days = getDaysRemaining(lastDonationDate);
    if (days <= 0) {
      return 'Eligible to Donate';
    } else {
      return 'Eligible in $days Day${days > 1 ? "s" : ""}';
    }
  }

  /// Get progress percentage (1.0 = fully eligible, 0.0 = just donated today)
  static double getEligibilityProgress(DateTime? lastDonationDate) {
    if (lastDonationDate == null) return 1.0;
    final daysPassed = DateTime.now().difference(lastDonationDate).inDays;
    if (daysPassed >= cooldownDays) return 1.0;
    if (daysPassed <= 0) return 0.0;
    return daysPassed / cooldownDays;
  }
}
