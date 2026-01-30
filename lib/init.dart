
import 'package:b2b_souq/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
// import 'package:permission_handler/permission_handler.dart';

final GlobalKey<NavigatorState> navigatorKey = Get.key;

Future<void> init() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitUp,
  ]);

  // Get.put(GlobalController(), permanent: true);
  // globalController = Get.find<GlobalController>(); 
  Get.put(AuthController(), permanent: true);

  

  // Future.delayed(const Duration(milliseconds: 500)).then((_) async {
  //   await Permission.notification.request();
  // });
}
