// ignore_for_file: unnecessary_null_comparison

import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';

class ServerMaintenance extends StatelessWidget {
  const ServerMaintenance({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(color: Colors.grey.withValues(alpha: 0.01)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  width: Get.width * 0.72,
                  child: Lottie.asset(
                    'assets/lottie/Maintenance.json',
                    repeat: true,
                  ),
                ),
              ),
              SizedBox(height: 4.h),
              SizedBox(
                width: Get.width * 0.72,
                child: Text(
                  "Server Maintenance. Please try after some time.",
                  style: TextStyle(
                    color:  Color(0xFF6B7280),
                    fontSize: 16.sp,
                    fontFamily: FontFamily.poppins,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              // Gap(16.h),
              // IntrinsicWidth(
              //   child: CustomButton(
              //     buttonText: 'Try again',
              //     onTap: () async {
              //       var res = await client.getProfile();
              //       if (res == null) {
              //         showErrorSnackbar(
              //           message: 'Server maintenance in progress',
              //           title: 'Try after some time',
              //         );
              //       } else {
              //         Get.offAllNamed(homeRoute);
              //       }
              //     },
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
