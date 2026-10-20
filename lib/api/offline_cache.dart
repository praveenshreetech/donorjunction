import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Offline Data Caching Engine for DonorJunction
class OfflineCache {
  static const String _keyCachedDonors = 'cached_donors_list';
  static const String _keyCachedPosts = 'cached_posts_list';

  /// Save donors list to local device storage
  static Future<void> cacheDonors(List<dynamic> donors) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyCachedDonors, jsonEncode(donors));
    } catch (_) {}
  }

  /// Retrieve cached donors list from local device storage
  static Future<List<dynamic>> getCachedDonors() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final str = prefs.getString(_keyCachedDonors);
      if (str != null && str.isNotEmpty) {
        return jsonDecode(str) as List<dynamic>;
      }
    } catch (_) {}
    return [];
  }

  /// Save blood posts to local storage
  static Future<void> cachePosts(List<dynamic> posts) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_keyCachedPosts, jsonEncode(posts));
    } catch (_) {}
  }

  /// Retrieve cached blood posts
  static Future<List<dynamic>> getCachedPosts() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final str = prefs.getString(_keyCachedPosts);
      if (str != null && str.isNotEmpty) {
        return jsonDecode(str) as List<dynamic>;
      }
    } catch (_) {}
    return [];
  }
}
