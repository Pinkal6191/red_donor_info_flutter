
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

class UserLocalStorage {
  static const String _userKey = 'user_data';

  static Future<void> saveUser(Userdatum user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  static Future<Userdatum?> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_userKey);
    if (jsonStr == null) return null;
    return Userdatum.fromJson(jsonDecode(jsonStr));
  }

  static Future<void> clearUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }
}
