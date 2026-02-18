import 'package:b2b_souq/controllers/global_controller.dart';
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/views/tabs/profile/controller/profilecontroller.dart';
import 'package:b2b_souq/widgets/addresssheet.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:b2b_souq/widgets/profileshimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:lottie/lottie.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final controller = Get.find<ProfileController>();

  final isEditing = false.obs;

  final nameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  void _fillFields() {
    final u = controller.user.value;
    if (u == null) return;

    nameCtrl.text = u.name ?? '';
    phoneCtrl.text = u.mobileNumber ?? '';
    emailCtrl.text = u.email ?? '';

    final addresses = u.addresses;
    addressCtrl.text = (addresses != null && addresses.isNotEmpty)
        ? addresses.first.address ?? ''
        : '';
  }

  void _enterEdit() {
    _fillFields();
    isEditing.value = true;
  }

  void _cancelEdit() {
    isEditing.value = false;
  }

  Future<void> _saveEdit() async {
    await controller.updateProfileInfo(
      name: nameCtrl.text,
      phone: phoneCtrl.text,
      email: emailCtrl.text,
    );
    isEditing.value = false;
  }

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
              controller.updateProfileImage(File(result.files.single.path!));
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

        body: AnimationLimiter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: AnimationConfiguration.toStaggeredList(
              duration: const Duration(milliseconds: 250),
              childAnimationBuilder: (widget) => SlideAnimation(
                horizontalOffset: 30.0,
                child: FadeInAnimation(child: widget),
              ),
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

                        if (isEditing.value) {
                          return SizedBox(
                            width: 220.w,
                            child: TextField(
                              cursorColor: Colors.black,
                              controller: nameCtrl,
                              textAlign: TextAlign.center,
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                              ),
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF3CAAAE),
                              ),
                            ),
                          );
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
                        child: Obx(() {
                          if (isEditing.value) {
                            return Row(
                              children: [
                                GestureDetector(
                                  onTap: controller.isUpdating.value
                                      ? null
                                      : _saveEdit,
                                  child: Obx(() {
                                    if (controller.isUpdating.value) {
                                      return SizedBox(
                                        width: 20.w,
                                        height: 20.h,
                                        child: Transform.scale(
                                          scale: 1.3,
                                          child: Lottie.asset(
                                            'assets/lottie/loading_gray.json',
                                            repeat: true,
                                            frameRate: FrameRate.max,
                                          ),
                                        ),
                                      );
                                    }

                                    return SvgPicture.asset(
                                      'assets/svg/save.svg',
                                      height: 22.h,
                                      width: 22.w,
                                      colorFilter: const ColorFilter.mode(
                                        Color(0xFF1B6F6A),
                                        BlendMode.srcIn,
                                      ),
                                    );
                                  }),
                                ),

                                SizedBox(width: 12.w),
                                GestureDetector(
                                  onTap: _cancelEdit,
                                  child: SvgPicture.asset(
                                    'assets/svg/closekyro.svg',
                                    height: 22.h,
                                    width: 22.w,
                                    colorFilter: const ColorFilter.mode(
                                      Color(0xFFBA8674),
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ],
                            );
                          }

                          return GestureDetector(
                            onTap: _enterEdit,
                            child: SvgPicture.asset(
                              'assets/svg/edit (2).svg',
                              height: 18.h,
                              width: 18.w,
                              colorFilter: const ColorFilter.mode(
                                Color(0xFFBA8674),
                                BlendMode.srcIn,
                              ),
                            ),
                          );
                        }),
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

                        if (isEditing.value) {
                          return TextField(
                            cursorColor: Colors.black,
                            controller: addressCtrl,
                            maxLines: 2,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                            style: TextStyle(
                              color: Color(0xFF6B8E8A),
                              fontSize: 12.sp,
                            ),
                          );
                        }

                        final addresses = controller.user.value?.addresses;
                        final address =
                            (addresses != null && addresses.isNotEmpty)
                            ? addresses.first.address
                            : '';

                        return Text(
                          address ?? '',
                          style: TextStyle(
                            color: Color(0xFF6B8E8A),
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
                              child: GestureDetector(
                                onTap: () {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.white,
                                    shape: const RoundedRectangleBorder(
                                      borderRadius: BorderRadius.vertical(
                                        top: Radius.circular(20),
                                      ),
                                    ),
                                    builder: (context) =>
                                        const AddAddressSheet(),
                                  );
                                },
                                child: SvgPicture.asset(
                                  'assets/svg/add.svg',
                                  height: 24.h,
                                  width: 24.w,
                                ),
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

                        if (isEditing.value) {
                          return TextField(
                            cursorColor: Colors.black,
                            controller: phoneCtrl,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          );
                        }

                        return Text(
                          controller.user.value!.mobileNumber ?? '',
                          style: TextStyle(fontSize: 12.sp),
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

                        if (isEditing.value) {
                          return TextField(
                            cursorColor: Colors.black,
                            controller: emailCtrl,
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                            ),
                          );
                        }

                        return Text(
                          controller.user.value!.email ?? '',
                          style: TextStyle(fontSize: 12.sp),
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
                              color: Color(0xff445C5D),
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
                                      color: Color(0xff445C5D),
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
                                      backgroundColor: const Color(0xff445C5D),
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
                                      style: TextStyle(
                                        color: Color(0xff445C5D),
                                      ),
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
          ),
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
