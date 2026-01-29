import 'package:b2b_souq/views/bottom_nav/main_shell.dart';
import 'package:b2b_souq/views/login/views/login.dart';
import 'package:b2b_souq/views/register/view/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      ensureScreenSize: true,
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            bottomSheetTheme: const BottomSheetThemeData(
              backgroundColor: Colors.white,
              elevation: 0,
            ),
          ),
          home: RegisterScreen(),
        );
      },
    );
  }
}
