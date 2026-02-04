import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StackedHeaderScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final Widget? bottomSheet;
  final VoidCallback? onBack;
  final String headerImage;
  final bool showBackButton;
  final bool showBottomSheet;
  final EdgeInsetsGeometry? bodyPadding;

  const StackedHeaderScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.headerImage,
    this.bottomSheet,
    this.onBack,
    this.showBackButton = true,
    this.showBottomSheet = true,
    this.bodyPadding,
  });

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final bottomInset = media.padding.bottom-18.h;

    final isSmallPhone = screenWidth < 360;
    final isMediumPhone1 = screenWidth >= 360 && screenWidth < 400;
    final isMediumPhone2 = screenWidth >= 400 && screenWidth < 420;
    final isLargePhone = screenWidth >= 420 && screenWidth < 460;
    final isExtraLargePhone = screenWidth >= 460 && screenWidth < 600;

    double whiteTop;

    if (isSmallPhone) {
      whiteTop = 120;
    } else if (isMediumPhone1) {
      whiteTop = 100.h;
    } else if (isMediumPhone2) {
      whiteTop = 75;
    } else if (isLargePhone) {
      whiteTop = 90;
    } else if (isExtraLargePhone) {
      whiteTop = 95;
    } else {
      whiteTop = 100;
    }

    /// DEFAULT padding (used everywhere unless overridden)
    final EdgeInsetsGeometry resolvedBodyPadding =
        bodyPadding ??
            EdgeInsets.fromLTRB(
              16.w,
              20.h,
              16.w,
              showBottomSheet ? 120.h : 24.h,
            );

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      body: Stack(
        children: [
          SizedBox(
            height: 240.h,
            width: double.infinity,
            child: Image.asset(
              headerImage,
              fit: BoxFit.cover,
            ),
          ),
          SafeArea(
            child: Padding(
              padding:  EdgeInsets.symmetric(horizontal: 18.w, vertical: 5.w),
              child: Stack(
                children: [
                  if (showBackButton)
                    Align(
                      alignment: Alignment.topLeft,
                      child: GestureDetector(
                        onTap: onBack ?? () => Navigator.pop(context),
                        child: const CircleAvatar(
                          backgroundColor: Color(0xffF2F3EA),
                          child: Icon(
                            Icons.arrow_back,
                            color: Color(0xff338286),
                            
                          ),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      title,
                      style:  TextStyle(
                        color: Color(0xFFB9E97A),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: FontFamily.poppins
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: whiteTop,
            left: 12.w,
            right: 12.w,
            bottom: showBottomSheet ? 0 : 12.h,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: SingleChildScrollView(
                padding: resolvedBodyPadding,
                child: body,
              ),
            ),
          ),
          if (showBottomSheet && bottomSheet != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, bottomInset),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 20,
                      offset: Offset(0, -6),
                    ),
                  ],
                ),
                child: bottomSheet,
              ),
            ),
        ],
      ),
    );
  }
}
