import 'dart:developer';
import 'dart:io';
import 'package:b2b_souq/rest/rest.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/widgets/snackbar.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class RegisterController extends GetxController {
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final addressController = TextEditingController();

  final selectedImage = Rxn<File>();

  void setImage(File file) {
    selectedImage.value = file;
  }

  bool validateFields() {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (email.isEmpty) {
      errorMessage.value = "Email is required";
      return false;
    }

    if (!GetUtils.isEmail(email)) {
      errorMessage.value = "Enter a valid email";
      return false;
    }

    if (password.isEmpty) {
      errorMessage.value = "Password is required";
      return false;
    }

    if (password.length < 6) {
      errorMessage.value = "Password must be at least 6 characters";
      return false;
    }

    if (password != confirm) {
      errorMessage.value = "Passwords do not match";
      return false;
    }

    errorMessage.value = '';
    return true;
  }

  Future<void> register() async {
    if (!validateFields()) {
      showESnackbar(Get.context!, errorMessage.value);
      return;
    }

    try {
      isLoading.value = true;

      final response = await client.register(
        name: nameController.text.trim(),
        phonenumber: phoneController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        address: addressController.text.trim(),
        image: selectedImage.value,
      );

      if (response != null) {
        showSSnackbar(Get.context!, "Registration successful");
        Get.context!.goNamed(loginRoute);
      } else {
        showESnackbar(Get.context!, "Registration failed");
      }

    } on DioException catch (e) {
      if (e.response != null && e.response!.data != null) {
        final data = e.response!.data;
        final message =
            data['message'] ??
            (data['errors'] != null
                ? data['errors'].values.first[0]
                : 'Registration failed');

        showESnackbar(Get.context!, message);
      } else {
        showESnackbar(Get.context!, "Network error");
      }
    } catch (e) {
      showESnackbar(Get.context!, "Oops! Something went wrong");
      log("Register error: $e");
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    addressController.dispose();
    super.onClose();
  }
}
