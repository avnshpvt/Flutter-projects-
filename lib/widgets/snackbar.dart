import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void showESnackbar(BuildContext context, String message) {
  Get.snackbar(
    '',
    message,
    snackPosition: SnackPosition.TOP,
    margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
    borderRadius: 12.sp,
    backgroundColor: const Color(0xFFE23A3A).withValues(alpha: 0.5),
    colorText: Colors.white,
    duration: const Duration(seconds: 3),
    titleText: const SizedBox.shrink(),
  );
}

void showSSnackbar(BuildContext context, String message) {
  Get.snackbar(
    '',
    message,
    snackPosition: SnackPosition.TOP,
    margin: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
    borderRadius: 12.sp,
    backgroundColor: const Color(0xff04594F).withValues(alpha: 0.5),
    colorText: Colors.white,
    duration: const Duration(seconds: 3),
    titleText: const SizedBox.shrink(),
  );
}
