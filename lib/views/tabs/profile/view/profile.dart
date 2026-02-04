import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductDetailsScaffold(
      title: 'Profile',
      showBackButton: false,
      headerImage: 'assets/png/pattern.png',
      images: const ['assets/png/restaurant (2).png'],
      topRightAction: CircleAvatar(
        radius: 18.r,
        backgroundColor: Colors.white,
        child: SvgPicture.asset(
          "assets/svg/edit (2).svg",
          height: 18,
          width: 18,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          Text(
            'Al Noor Restaurant',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B6F6A),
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
                _KeyValue('Customer ID', 'ID569823'),
                _KeyValue('Account Created', '08-04-2025, 11:43 PM'),
                Divider(height: 28.h),
                Text(
                  'Address',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.poppins,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  'Al Noor Restaurant\nBlock 318, Hoora, Manama, Kingdom of Bahrain',
                  style: TextStyle(
                    color: Color(0xFF6B8E8A),
                    fontWeight: FontWeight.w400,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                  ),
                ),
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
                Divider(height: 28.h),
                Text(
                  'Mobile number',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.poppins,
                    fontSize: 14.sp,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  '+973 39687409',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                  ),
                ),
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
                Text(
                  'alnoor.restaurant@gmail.com',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                  ),
                ),

                Divider(height: 28.h),
                Text('Delete Account', style: TextStyle(color: Colors.red)),
              ],
            ),
          ),
          SizedBox(height: 80.h),
        ],
      ),
    );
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
