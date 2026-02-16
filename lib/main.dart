import 'package:b2b_souq/controllers/auth_controller.dart';
import 'package:b2b_souq/init.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/utils/offline/globalofflinegate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  await init();
  final authController = Get.find<AuthController>();
  runApp(MyApp(authController: authController));
}

class MyApp extends StatelessWidget {
  final AuthController authController;
  const MyApp({super.key, required this.authController});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      ensureScreenSize: true,
      builder: (context, child) {
        return GetMaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'B2B Souq',
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            bottomSheetTheme: const BottomSheetThemeData(
              backgroundColor: Colors.transparent,
              elevation: 0,
            ),
          ),
          routeInformationParser: createRouter(
            authController,
          ).routeInformationParser,
          routerDelegate: createRouter(authController).routerDelegate,
          routeInformationProvider: createRouter(
            authController,
          ).routeInformationProvider,

          builder: (context, child) {
            if (child == null) return const SizedBox();
            return NetworkGate(child: child);
          },
        );
      },
    );
  }
}
