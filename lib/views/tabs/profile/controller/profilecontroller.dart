import 'dart:io';

import 'package:b2b_souq/rest/rest.dart';
import 'package:b2b_souq/views/tabs/profile/model/profilemodel.dart';
import 'package:b2b_souq/widgets/snackbar.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final isLoading = false.obs;
  final isUpdating = false.obs;

  final profile = Rxn<ProfileModel>();
  final user = Rxn<User>();
  final errorMessage = ''.obs;

  Future<void> fetchProfile() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';

      final response = await client.getProfile();

      if (response.status == true) {
        profile.value = response;
        user.value = response.data?.user;
      } else {
        errorMessage.value = response.message ?? 'Failed to load profile';
      }
    } catch (e) {
      errorMessage.value = "Oops! Something went wrong";
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> editProfile({
    String? name,
    String? phone,
    String? email,
    File? image,
  }) async {
    try {
      isUpdating.value = true;
      errorMessage.value = '';

      final raw = await client.editProfile(
        name: name,
        phonenumber: phone,
        email: email,
        image: image,
      );

      final ProfileModel response = raw is ProfileModel
          ? raw
          : ProfileModel.fromJson(raw);

      if (response.status == true) {
        profile.value = response;
        user.value = response.data?.user;

        user.refresh();
        profile.refresh();

        // showSSnackbar(
        //   Get.context!,
        //   response.message ?? "Profile updated",
        // );

        return true;
      } else {
        errorMessage.value = response.message ?? "Update failed";
        showESnackbar(Get.context!, errorMessage.value);
        return false;
      }
    } catch (e) {
      errorMessage.value = "Update failed";
      showESnackbar(Get.context!, e.toString());
      return false;
    } finally {
      isUpdating.value = false;
    }
  }

  Future<void> updateProfileImage(File image) async {
    await editProfile(image: image);
  }

  Future<void> updateProfileInfo({
    String? name,
    String? phone,
    String? email,
  }) async {
    await editProfile(name: name, phone: phone, email: email);
  }
}
