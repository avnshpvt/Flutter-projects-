// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'package:b2b_souq/rest/rest.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/views/login/model/loginmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

late final GlobalController globalController;

class GlobalController extends GetxController {
  RxString appVersion = ''.obs;
  SharedPreferences? _prefs;
  bool _isLoggedIn = false;
  Rx<LoginModel?> user = Rx<LoginModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _initSharedPreferences();
  }

  Future<void> _initSharedPreferences() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> _ensurePrefsInitialized() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> checkLoginStatus() async {
    await _ensurePrefsInitialized();
    _isLoggedIn = _prefs?.getBool('isLoggedIn') ?? false;
    log('_isLoggedIn: $_isLoggedIn');

    if (_isLoggedIn) {
      final String? userJson = _prefs?.getString('user');
      log('userJson: $userJson');
      if (userJson != null && userJson.isNotEmpty) {
        try {
          user.value = LoginModel.fromJson(jsonDecode(userJson));
          log('[DEBUG] Token after loading: ${user.value?.onlineToken}');
        } catch (e) {
          log('[ERROR] Failed parsing saved user JSON: $e');
          _isLoggedIn = false;
          user.value = null;
        }
      }
    }
  }

  Future<void> saveLoginStatus(bool status, LoginModel response) async {
    await _ensurePrefsInitialized();

    user.value = response;
    log('[DEBUG] User: ${user.value?.toJson()}');
    log('[DEBUG] Saving token: ${user.value?.onlineToken}');

    await _prefs?.setBool('isLoggedIn', status);
    await _prefs?.setString('user', jsonEncode(user.value?.toJson()));
    await _prefs?.setString('authToken', user.value?.onlineToken ?? '');
    _isLoggedIn = status;
  }

  bool get isLoggedIn => _isLoggedIn;
  String? get token => user.value?.onlineToken;
  String? get usercode => user.value?.data?.user?.userCode;
  String get name => user.value?.data?.user?.name ?? '';
  String get email => user.value?.data?.user?.email ?? '';
  int get userId => user.value?.data?.user?.id ?? 0;

  Future<void> checkAndNavigate(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 2));
    if (isLoggedIn) {
      context.goNamed(navigationRoute);
    } else {
      context.goNamed(loginRoute);
    }
  }

  // Future<void> deleteAccount(BuildContext context) async {
  //   try {
  //     await client.deleteaccount();
  //     await localLogout(context);
  //   } catch (e) {
  //     log('Delete account failed: $e');
  //     rethrow;
  //   }
  // }

  Future<void> logout(BuildContext context) async {
    try {
      final response = await client.logout();
      log('Logout successful: $response');
    } catch (e) {
      log('Logout failed: $e');
    } finally {
      localLogout(context);
    }
  }

  Future<void> localLogout(BuildContext context) async {
    await _ensurePrefsInitialized();

    // Clear user data
    user.value = null;
    _isLoggedIn = false;

    // Clear all SharedPreferences data
    await _prefs?.clear();

    // Clear secure storage
    const storage = FlutterSecureStorage();
    await storage.deleteAll();

    // Reset all GetX controllers to clear cached data
    // This ensures fresh data for the next user without disposing controllers
    try {
      // if (Get.isRegistered<LoginController>()) {
      //   Get.find<LoginController>().resetState();
      // }
      // if (Get.isRegistered<ProfileController>()) {
      //   Get.find<ProfileController>().resetState();
      // }
      // if (Get.isRegistered<IndustryController>()) {
      //   Get.find<IndustryController>().resetState();
      // }
      // if (Get.isRegistered<RegisterController>()) {
      //   Get.find<RegisterController>().resetState();
      // }
      // if (Get.isRegistered<DropdownController>()) {
      //   Get.find<DropdownController>().resetState();
      // }
      // if (Get.isRegistered<AgentLocationController>()) {
      //   Get.find<AgentLocationController>().resetState();
      // }
      // if (Get.isRegistered<AdSubmitController>()) {
      //   Get.find<AdSubmitController>().resetState();
      // }
      // if (Get.isRegistered<AdRequestController>()) {
      //   Get.find<AdRequestController>().resetState();
      // }
      // if (Get.isRegistered<CampaignController>()) {
      //   Get.find<CampaignController>().resetState();
      // }
      // if (Get.isRegistered<AdDetailController>()) {
      //   Get.find<AdDetailController>().resetState();
      // }
      // if (Get.isRegistered<ProfileAdController>()) {
      //   Get.find<ProfileAdController>().resetState();
      // }
      // if (Get.isRegistered<DashboardAgeController>()) {
      //   Get.find<DashboardAgeController>().resetState();
      // }
      // if (Get.isRegistered<DashboardPieController>()) {
      //   Get.find<DashboardPieController>().resetState();
      // }
      // if (Get.isRegistered<TransactionController>()) {
      //   Get.find<TransactionController>().resetState();
      // }
      // if (Get.isRegistered<AuthController>()) {
      //   Get.find<AuthController>().logout();
      // }
    } catch (e) {
      log('[DEBUG] Error resetting controllers: $e');
    }

    // Reset preferences instance to ensure clean state
    _prefs = await SharedPreferences.getInstance();

    if (context.mounted) {
      // Get.offAll(() => const LoginScreen());
      context.goNamed(loginRoute);
    }
  }
}
