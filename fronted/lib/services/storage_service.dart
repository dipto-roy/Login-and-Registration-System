import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user_model.dart';

class StorageService {
  static const String _tokenKey = 'jwt_token';
  static const String _userKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';

  // Save JWT token
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    print('Token saved to local storage');
  }

  // Get JWT token
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    if (token != null) {
      print('Token retrieved from storage: ${token.substring(0, 20)}...');
    } else {
      print('No token found in storage');
    }
    return token;
  }

  // Save user data
  static Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(user.toJson());
    await prefs.setString(_userKey, userJson);
    await prefs.setBool(_isLoggedInKey, true);
    print('User data saved to local storage: ${user.email}');
  }

  // Get user data
  static Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      try {
        final userMap = jsonDecode(userJson);
        final user = UserModel.fromJson(userMap);
        print('User data retrieved from storage: ${user.email}');
        return user;
      } catch (e) {
        print('Error parsing user data: $e');
        return null;
      }
    }
    print('No user data found in storage');
    return null;
  }

  // Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
    return token != null && isLoggedIn;
  }

  // Clear all stored data (for logout)
  static Future<void> clearStorage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
    await prefs.setBool(_isLoggedInKey, false);
    print('All user data cleared from storage');
  }

  // Save both token and user data at once
  static Future<void> saveUserSession(String token, UserModel user) async {
    await Future.wait([saveToken(token), saveUser(user)]);
    print('Complete user session saved');
  }
}
