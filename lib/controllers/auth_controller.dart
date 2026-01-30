// ignore_for_file: unused_field

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final _storage = const FlutterSecureStorage();
  final token = RxnString();
  final isAuthenticated = false.obs;
  final isLoading = false.obs;

  Future<void> logout() async {
    isAuthenticated.value = false;
    token.value = null;
    await _storage.delete(key: 'auth_json');
  }
}
