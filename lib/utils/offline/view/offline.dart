
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 28.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 240.h,
                child: Lottie.asset(
                  'assets/lottie/No Connection.json',
                  repeat: true,
                ),
              ),
              Text(
                'No Internet Connection',
                style: TextStyle(
                  fontFamily: FontFamily.poppins,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color.fromARGB(255, 131, 138, 152),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'You are currently offline. Please check your network connection and try again.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: FontFamily.poppins,
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF6B7280),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
