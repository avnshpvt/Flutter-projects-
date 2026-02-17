import 'dart:developer';
import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/rest/rest.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/views/login/model/loginmodel.dart';
import 'package:b2b_souq/widgets/snackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class LoginController extends GetxController {
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final loginData = Rxn<LoginModel>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future<void> login() async {
     final email = emailController.text.trim();
  final password = passwordController.text.trim();

  if (email.isEmpty || password.isEmpty) {
    showESnackbar(Get.context!, "Please fill all fields");
    return;
  }
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await client.login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      loginData.value = response;

       if (response.token != null && response.token!.isNotEmpty) {
        await globalController.saveLoginStatus(true, response);
        Get.context!.goNamed(navigationRoute);
      } else {
        showESnackbar(Get.context!, "Invalid credentials");
      }
    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        final message =
            data['message'] ??
            (data['errors'] != null
                ? data['errors'].values.first[0]
                : 'Login failed');
        showESnackbar(Get.context!, message);
      } else {
        showESnackbar(Get.context!, "Oops! Something went wrong");
      }
      // log("Login error: $e");
    } catch (e) {
      showESnackbar(Get.context!, "Oops! Something went wrong");
      log("Login error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

