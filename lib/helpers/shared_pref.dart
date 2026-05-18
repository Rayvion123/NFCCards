import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static SharedPreferences? prefs;
  static String isLoggedIn = 'isLoggedIn';
  static String email = 'email';
}
