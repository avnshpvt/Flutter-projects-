
import 'package:b2b_souq/controllers/auth_controller.dart';
import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/utils/offline/controller/offline_controller.dart';
import 'package:b2b_souq/views/login/controller/logincontroller.dart';
import 'package:b2b_souq/views/register/controller/registrationcontroller.dart';
import 'package:b2b_souq/views/tabs/profile/controller/profilecontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

final GlobalKey<NavigatorState> navigatorKey = Get.key;

Future<void> init() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitUp,
  ]);

  Get.put(GlobalController(), permanent: true);
  globalController = Get.find<GlobalController>(); 
  Get.put(AuthController(), permanent: true);
  Get.put(NetworkController(), permanent: true);
  Get.lazyPut(() => LoginController(), fenix: true);
  Get.lazyPut(() => RegisterController(), fenix: true);
  Get.lazyPut(() => ProfileController(), fenix: true);

  Future.delayed(const Duration(milliseconds: 500)).then((_) async {
    await Permission.notification.request();
  });
}
