// ignore_for_file: use_build_context_synchronously
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class CustomAlertDialog extends StatelessWidget {
  const CustomAlertDialog({
    super.key,
    this.content = "Something went wrong. Please login and try again.",
    this.title = "Error Occurred.",
  });

  final String content;
  final String title;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        title,
        style: TextStyle(
          fontFamily: FontFamily.poppins,
          fontSize: 16.h,
          fontWeight: FontWeight.w600,
          color: const Color(0xff344D9E),
        ),
      ),
      content: Text(
        content,
        style: TextStyle(
          fontFamily: FontFamily.poppins,
          fontSize: 14.h,
          fontWeight: FontWeight.w400,
          color: const Color(0xff344D9E),
        ),
      ),
      contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
      actions: [
        TextButton(
          onPressed: () async {
            context.pop();
          },
          child: Text(
            'OK',
            style: TextStyle(
              fontFamily: FontFamily.poppins,
              fontSize: 12.h,
              fontWeight: FontWeight.w600,
              color: const Color(0xff344D9E),
            ),
          ),
        ),
      ],
    );
  }
}
