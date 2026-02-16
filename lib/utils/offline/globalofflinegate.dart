
import 'package:b2b_souq/utils/offline/controller/offline_controller.dart';
import 'package:b2b_souq/utils/offline/view/offline.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NetworkGate extends StatelessWidget {
  final Widget child;
  const NetworkGate({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<NetworkController>();

    return Obx(() {
      if (!controller.isOnline.value) {
        return const OfflineScreen();
      }
      return child;
    });
  }
}
