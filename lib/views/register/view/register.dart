import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                          _InputField(
                            label: 'Email/ Mobile',
                            initialValue: 'alnoor.restaurant@gmail.com',
                            obscure: false,
                          ),
                          const SizedBox(height: 14),
                          _InputField(
                            label: 'Password',
                            initialValue: 'password',
                            obscure: true,
                          ),
                          const SizedBox(height: 14),
                          _InputField(
                            label: 'confirm Password',
                            initialValue: 'confirm Password',
                            obscure: true,
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFB9775A),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                              onPressed: () {},
                              icon: SvgPicture.asset(
                                "assets/svg/login2.svg",
                                height: 20.h,
                                width: 20.w,
                              ),
                              label: Text(
                                'REGISTER',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ),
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

class _InputField extends StatelessWidget {
  final String label;
  final String initialValue;
  final bool obscure;

  const _InputField({
    required this.label,
    required this.initialValue,
    required this.obscure,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Color(0xff5E7A7B),
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.poppins,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          cursorColor: Color(0xff5E7A7B),
          initialValue: initialValue,
          obscureText: obscure,
          style: TextStyle(
            fontSize: 12.sp,
            fontFamily: FontFamily.poppins,
            color: Color(0xff5E7A7B),
            fontWeight: FontWeight.w500,
          ),
          decoration: InputDecoration(
            fillColor: Color(0xff5E7A7B),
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
