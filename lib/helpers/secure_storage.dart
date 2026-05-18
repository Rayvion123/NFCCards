import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorage {
  static FlutterSecureStorage? secureStorage;

  static Future<void> saveAccessToken(String? accessToken) async {
    if (secureStorage != null) {
      await secureStorage!.write(key: 'accessToken', value: accessToken ?? '');
      await secureStorage!.write(
        key: 'tokenSavedAt',
        value: DateTime.now().toIso8601String(),
      );
    } else {
      throw Exception("FlutterSecureStorage not initialized");
    }
  }

  static Future<String?> getAccessToken() async {
    if (secureStorage != null) {
      return await secureStorage!.read(key: 'accessToken');
    } else {
      throw Exception("FlutterSecureStorage not initialized");
    }
  }

  static Future<void> delete() async {
    if (secureStorage != null) {
      await secureStorage!.deleteAll();
    } else {
      throw Exception("FlutterSecureStorage not initialized");
    }
  }
}
