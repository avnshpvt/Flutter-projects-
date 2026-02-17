import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/views/tabs/profile/controller/profilecontroller.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:b2b_souq/widgets/profileshimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileController>();
    if (controller.user.value == null && !controller.isLoading.value) {
      controller.fetchProfile();
    }
    return Obx(() {
      final imagePath = controller.user.value?.image;
      final profileImage = (imagePath == null || imagePath.isEmpty)
          ? ''
          : "http://192.168.29.121:8000/storage/$imagePath";

      return ProductDetailsScaffold(
        title: 'Profile',
        showBackButton: false,
        headerImage: 'assets/png/pattern.png',
        images: [profileImage],


topRightAction: GestureDetector(
  onTap: () async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image,
      allowMultiple: false,
    );

    if (result != null && result.files.single.path != null) {
      controller.updateProfileImage(
        File(result.files.single.path!),
      );
    }
  },
  child: CircleAvatar(
    radius: 18.r,
    backgroundColor: Colors.white,
    child: SvgPicture.asset(
      "assets/svg/edit (2).svg",
      height: 18,
      width: 18,
    ),
  ),
),


        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return AppShimmer(width: 160, height: 18);
                    }

                    return Text(
                      controller.user.value!.name.toString(),
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF3CAAAE),
                      ),
                    );
                  }),

                  Positioned(
                    right: 0,
                    child: SvgPicture.asset(
                      'assets/svg/edit (2).svg',
                      height: 18.h,
                      width: 18.w,
                      colorFilter: ColorFilter.mode(
                        Color(0xFFBA8674),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: Color(0xffD5EEB2).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: const Color(0xFFE3EAE9)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _StatItem(value: '5', label: 'Total Ordered'),
                  _VerticalLine(),
                  _StatItem(value: '25', label: 'Completed', active: true),
                  _VerticalLine(),
                  _StatItem(value: '4', label: 'Cancelled'),
                ],
              ),
            ),

            SizedBox(height: 20.h),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE3EAE9)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Account Details',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppShimmer(width: 90, height: 12),
                          AppShimmer(width: 120, height: 12),
                        ],
                      );
                    }

                    return _KeyValue(
                      'Customer ID',
                      controller.user.value!.userCode ?? '',
                    );
                  }),
                  SizedBox(height: 3.h),
                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: const [
                          AppShimmer(width: 110, height: 12),
                          AppShimmer(width: 140, height: 12),
                        ],
                      );
                    }

                    return _KeyValue(
                      'Account Created',
                      controller.user.value!.createdAt ?? '',
                    );
                  }),

                  Divider(height: 28.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Address',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.poppins,
                          fontSize: 14.sp,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFEAF7D8),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: const Color(
                              0xFF688384,
                            ).withValues(alpha: 0.5),
                          ),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 2.h,
                        ),
                        child: Text(
                          "Primary",
                          style: TextStyle(
                            fontSize: 8.sp,
                            color: const Color(0xFF5E7A7B),
                            fontWeight: FontWeight.w500,
                            fontFamily: FontFamily.poppins,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6.h),

                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          AppShimmer(width: double.infinity, height: 12),
                          SizedBox(height: 6),
                          AppShimmer(width: 200, height: 12),
                        ],
                      );
                    }

                    final addresses = controller.user.value?.addresses;
                    final address = (addresses != null && addresses.isNotEmpty)
                        ? addresses.first.address
                        : '';

                    return Text(
                      address ?? '',
                      style: TextStyle(
                        color: Color(0xFF6B8E8A),
                        fontWeight: FontWeight.w400,
                        fontFamily: FontFamily.poppins,
                        fontSize: 12.sp,
                      ),
                    );
                  }),

                  Divider(height: 20.h),
                  Text(
                    'Building 154, Road 70, Block 321, Gudaibiya,\nManama, Kingdom of Bahrain',
                    style: TextStyle(
                      color: Color(0xFF6B8E8A),
                      fontWeight: FontWeight.w400,
                      fontFamily: FontFamily.poppins,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(
                    height: 25.h,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Divider(),
                        Positioned(
                          right: 0,
                          child: SvgPicture.asset(
                            'assets/svg/add.svg',
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Text(
                    'Mobile number',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return const AppShimmer(width: 140, height: 12);
                    }

                    return Text(
                      controller.user.value!.mobileNumber ?? '',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: FontFamily.poppins,
                        fontSize: 12.sp,
                      ),
                    );
                  }),

                  Divider(height: 28.h),
                  Text(
                    'Email Id',
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                      fontSize: 14.sp,
                    ),
                  ),
                  SizedBox(height: 6.h),
                  Obx(() {
                    if (controller.isLoading.value ||
                        controller.user.value == null) {
                      return const AppShimmer(width: 200, height: 12);
                    }

                    return Text(
                      controller.user.value!.email ?? '',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontFamily: FontFamily.poppins,
                        fontSize: 12.sp,
                      ),
                    );
                  }),

                  Divider(height: 28.h),
                  GestureDetector(
                    onTap: () {
                      Get.defaultDialog(
                        title: "Logout",
                        titleStyle: TextStyle(
                          fontFamily: FontFamily.poppins,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF344D9E),
                        ),
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Center(
                              child: Text(
                                "Are you sure you want to log out?",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xFF6271A1),
                                ),
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => Get.back(),
                                style: TextButton.styleFrom(
                                  backgroundColor: const Color(0xff344D9E),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  "No",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                              const SizedBox(width: 12),
                              TextButton(
                                onPressed: () {
                                  globalController.logout(context);
                                  Get.back();
                                },
                                child: const Text(
                                  "Yes",
                                  style: TextStyle(color: Color(0xff344D9E)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/svg/logout (2).svg',
                          height: 18.h,
                          width: 18.w,
                        ),
                        SizedBox(width: 16.w),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: Color(0xff445C5D),
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            fontFamily: FontFamily.poppins,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 80.h),
          ],
        ),
      );
    });
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final bool active;

  const _StatItem({
    required this.value,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontFamily: FontFamily.poppins,
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: active ? const Color(0xFF1B6F6A) : Colors.black,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Color(0xFF6B8E8A),
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.poppins,
          ),
        ),
      ],
    );
  }
}

class _KeyValue extends StatelessWidget {
  final String keyText;
  final String valueText;

  const _KeyValue(this.keyText, this.valueText);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          keyText,
          style: TextStyle(
            color: Color(0xFF6B8E8A),
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.poppins,
            fontSize: 12.sp,
          ),
        ),
        Text(
          valueText,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.poppins,
            fontSize: 12.sp,
          ),
        ),
      ],
    );
  }
}

class _VerticalLine extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(height: 32.h, width: 1, color: const Color(0xFFE3EAE9));
  }
}
