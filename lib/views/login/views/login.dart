import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/views/login/controller/logincontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final LoginController controller;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    controller = Get.find<LoginController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipPath(
              clipper: BottomCurveClipper(),
              child: Image.asset(
                'assets/png/loginb2b.png',
                height: 450.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withValues(alpha: 0.15)),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: KeyboardVisibilityBuilder(
              builder: (context, isKeyboardVisible) {
                return Padding(
                  padding: EdgeInsets.only(
                    left: 12.w,
                    right: 12.w,
                    bottom: isKeyboardVisible ? 95.h : 0,
                  ),
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(
                      minHeight: MediaQuery.of(context).size.height * 0.65,
                    ),
                    padding: EdgeInsets.fromLTRB(32.w, 60.h, 32.w, 24.h),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('assets/png/logo.png', height: 50.h),
                          SizedBox(height: 25.h),
                          Text(
                            'Login to your account',
                            style: TextStyle(
                              fontFamily: FontFamily.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E4F4F),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                _InputField(
                                  hint: 'Enter your email or phone',
                                  label: 'Email / Mobile',
                                  controller: controller.emailController,
                                  obscure: false,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Email or mobile is required,';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 14),
                                _InputField(
                                  hint: 'Enter your password',
                                  label: 'Password',
                                  controller: controller.passwordController,
                                  obscure: true,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Password is required';
                                    }
                                    if (value.length < 6) {
                                      return 'Password must be at least 6 characters';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),
                          Obx(() {
                            if (controller.errorMessage.value.isEmpty) {
                              return const SizedBox.shrink();
                            }
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Text(
                                controller.errorMessage.value,
                                style: TextStyle(
                                  color: Colors.red,
                                  fontSize: 12.sp,
                                ),
                              ),
                            );
                          }),
                          Row(
                            children: [
                              Checkbox(
                                value: true,
                                onChanged: (_) {},
                                activeColor: Color(0xFF2E4F4F),
                              ),
                              Text(
                                'Remember me',
                                style: TextStyle(
                                  color: Color(0xFF445C5D),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 10.sp,
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Forgot password?',
                                style: TextStyle(
                                  color: Color(0xFFB9775A),
                                  fontWeight: FontWeight.w500,
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 10.sp,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Obx(() {
                            return SizedBox(
                              width: double.infinity,
                              height: 48,
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Color(0xFFB9775A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                onPressed: controller.isLoading.value
                                    ? null
                                    : () async {
                                        FocusScope.of(context).unfocus();

                                        if (!_formKey.currentState!
                                            .validate()) {
                                          return;
                                        }

                                        await controller.login();
                                      },
                                icon: controller.isLoading.value
                                    ? SizedBox(
                                        width: 18.w,
                                        height: 18.h,
                                        child: Transform.scale(
                                          scale: 1.4,
                                          child: Lottie.asset(
                                            'assets/lottie/loading_gray.json',
                                            repeat: true,
                                            frameRate: FrameRate.max,
                                          ),
                                        ),
                                      )
                                    : SvgPicture.asset(
                                        "assets/svg/login2.svg",
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                label: Text(
                                  controller.isLoading.value
                                      ? 'Logging in...'
                                      : 'LOGIN',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: FontFamily.poppins,
                                    fontSize: 14.sp,
                                  ),
                                ),
                              ),
                            );
                          }),

                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account ? ",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 11.sp,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  context.goNamed(registerRoute);
                                },
                                child: Text(
                                  "Register",
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: Color(0xFFB9775A),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: FontFamily.poppins,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).viewPadding.bottom,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class BottomCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 60);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 20,
      size.width,
      size.height - 60,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class _InputField extends StatefulWidget {
  final String label;
  final String? hint;
  final TextEditingController controller;
  final bool obscure;
  final String? Function(String?)? validator;

  const _InputField({
    required this.label,
    required this.controller,
    required this.obscure,
    this.hint,
    this.validator,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: 12.sp,
            color: const Color(0xff5E7A7B),
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.poppins,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: widget.controller,
          obscureText: _isObscured,
          validator: widget.validator,
          style: TextStyle(
            fontSize: 12.sp,
            fontFamily: FontFamily.poppins,
            color: const Color(0xff5E7A7B),
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: TextStyle(
              fontSize: 12.sp,
              fontFamily: FontFamily.poppins,
              color: const Color(0xff5E7A7B).withValues(alpha: 0.5),
              fontWeight: FontWeight.w500,
            ),

            suffixIcon: widget.obscure
                ? IconButton(
                    icon: Icon(
                      _isObscured ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xff5E7A7B),
                      size: 16.h,
                    ),
                    onPressed: () {
                      setState(() {
                        _isObscured = !_isObscured;
                      });
                    },
                  )
                : null,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: Colors.black12),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(5),
              borderSide: const BorderSide(color: Colors.black26),
            ),
          ),
        ),
      ],
    );
  }
}
