import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

bool _navigated = false;
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;

    final global = Get.find<GlobalController>();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );

    _controller.forward();

     WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (_navigated) return;
      _navigated = true;

      await global.checkLoginStatus();
      await Future.delayed(const Duration(seconds: 3));

      if (!mounted) return;

      if (global.isLoggedIn) {
        context.goNamed(navigationRoute);
        // Get.offAll(() => const NavigationScreen());
      } else {
        context.goNamed(loginRoute);
        // Get.offAll(() => const LoginScreen());
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: FadeTransition(
          opacity: _fade,
          child: SvgPicture.asset(
            'assets/svg/logo.svg',
            width: 150.w,
            height: 150.h,
          ),
        ),
      ),
    );
  }
}