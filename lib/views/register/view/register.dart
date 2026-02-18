import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/views/register/controller/registrationcontroller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<RegisterController>();
    final formKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: Color(0xffF4F6F5),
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
                'assets/png/registerbg.png',
                height: 450.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Positioned(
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
                    bottom: isKeyboardVisible ? 180.h : 0,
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('assets/png/logo.png', height: 50.h),
                          SizedBox(height: 25.h),
                          Text(
                            'Create an account',
                            style: TextStyle(
                              fontFamily: FontFamily.poppins,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2E4F4F),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Form(
                            key: formKey,
                            child: Column(
                              children: [
                                _InputField(
                                  hint: 'Enter your email or phone',
                                  label: 'Email / Mobile',
                                  controller: controller.emailController,
                                  obscure: false,
                                  validator: (v) {
                                    if (v == null || v.trim().isEmpty) {
                                      return 'Email is required';
                                    }
                                    if (!GetUtils.isEmail(v.trim())) {
                                      return 'Enter valid email';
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
                                  validator: (v) {
                                    if (v == null || v.isEmpty) {
                                      return 'Password required';
                                    }
                                    if (v.length < 6) {
                                      return 'Minimum 6 characters';
                                    }
                                    return null;
                                  },
                                ),
                                const SizedBox(height: 14),
                                _InputField(
                                  hint: 'Confirm your password',
                                  label: 'Confirm Password',
                                  controller:
                                      controller.confirmPasswordController,
                                  obscure: true,
                                  validator: (v) {
                                    if (v !=
                                        controller.passwordController.text) {
                                      return 'Passwords do not match';
                                    }
                                    return null;
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: Obx(() {
                              return ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFB9775A),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                ),
                                onPressed: () {
                                  FocusScope.of(context).unfocus();

                                  if (!formKey.currentState!.validate()) {
                                    return;
                                  }

                                  controller.register();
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
                                    : SvgPicture.asset("assets/svg/login2.svg"),
                                label: Text(
                                  controller.isLoading.value
                                      ? "Registering..."
                                      : "REGISTER",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: FontFamily.poppins,
                                  ),
                                ),
                              );
                            }),
                          ),
                          SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Do you have an account ? ",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 11.sp,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  context.goNamed(loginRoute);
                                },
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    color: Color(0xFFB9775A),
                                    fontWeight: FontWeight.w600,
                                    fontFamily: FontFamily.poppins,
                                  ),
                                ),
                              ),
                              SizedBox(
                                height:
                                    MediaQuery.of(context).viewPadding.bottom +
                                    8,
                              ),
                            ],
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
  final String hint;
  final TextEditingController controller;
  final bool obscure;
  final String? Function(String?)? validator;

  const _InputField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.obscure,
    this.validator,
  });

  @override
  State<_InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<_InputField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    final isPassword = widget.obscure;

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
          cursorColor: const Color(0xff5E7A7B),
          controller: widget.controller,
          obscureText: _obscureText,
          validator: widget.validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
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
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility_off : Icons.visibility,
                      color: const Color(0xff5E7A7B),
                      size: 16.h,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureText = !_obscureText;
                      });
                    },
                  )
                : null,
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
