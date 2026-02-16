import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductDetailsScaffold(
      title: 'Order Details',
      headerImage: 'assets/png/pattern.png',
      images: const [
        'assets/png/beetroot1.png',
        'assets/png/beetroot2.png',
        'assets/png/beetroot3.png',
        'assets/png/beetroot4.png',
      ],
      topRightAction: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.favorite_border, color: Color(0xFF1B6F6A)),
      ),
      bottomSheet: Row(
        children: [
          Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF7E9896)),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: SvgPicture.asset(
              "assets/svg/compare.svg",
              fit: BoxFit.scaleDown,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                context.pushNamed(ordersuccessfulRoute);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB47A64),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                'CHECK OUT 28.000      ➝',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFamily: FontFamily.poppins,
                  fontSize: 15.sp,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 6.h),
          Text(
            'Beetroot',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 19.sp,
              color: Color(0xFF3CAAAE),
            ),
          ),
          SizedBox(height: 6.h),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7D8),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: const Color(0xFF688384).withValues(alpha: 0.5),
              ),
            ),
            padding: EdgeInsets.only(
              left: 12.w,
              right: 12.w,
              top: 4.h,
              bottom: 4.h,
            ),
            child: Text(
              "Vegetables",
              style: TextStyle(
                fontSize: 9.sp,
                color: const Color(0xFF5E7A7B),
                fontWeight: FontWeight.w500,
                fontFamily: FontFamily.poppins,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'BD: 26.000',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 19.sp,
            ),
          ),

          SizedBox(height: 14.h),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: const Color(0xFF7E9896)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.remove, size: 18.sp),
                SizedBox(width: 14),
                Text(
                  '20 Kg',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                  ),
                ),
                SizedBox(width: 14),
                Icon(Icons.add, size: 18.sp),
              ],
            ),
          ),

          SizedBox(height: 22.h),

          _SectionTile(
            title: 'Delivery Location',
            subtitle:
                'Al Noor Restaurant\nBlock 318, Hoora, Manama,\nKingdom of Bahrain',
            icon: Icons.location_on_outlined,
          ),

          const SizedBox(height: 14),

          _SectionTile(
            title: 'Payment Method',
            subtitle: 'Cash on Delivery (COD)',
            icon: Icons.payments_outlined,
          ),

          const SizedBox(height: 18),

          Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _PriceRow('Sub total', 'BD: 26.000'),
                SizedBox(height: 6),
                _PriceRow('Shipping Cost', 'BD: 2.000'),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Divider(
            color: Color(0xff5E7A7B).withValues(alpha: 0.2),
            thickness: 1,
            indent: 0,
            endIndent: 0,
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total:',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 13.sp,
                ),
              ),
              Text(
                'BD: 28.000',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFamily: FontFamily.poppins,
                  fontSize: 22.sp,
                  color: Color(0xff445C5D),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h),
          Divider(
            color: Color(0xff5E7A7B).withValues(alpha: 0.2),
            thickness: 1,
            indent: 0,
            endIndent: 0,
          ),
        ],
      ),
    );
  }
}

class _SectionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _SectionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon(icon, size: 20.sp, color: const Color(0xFF6B8E8A)),
        //  SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontFamily: FontFamily.poppins,
                  fontSize: 12.sp,
                  color: Color(0xFF6B8E8A),
                ),
              ),
            ],
          ),
        ),
        const Icon(Icons.keyboard_arrow_down),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;

  const _PriceRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontFamily: FontFamily.poppins,
            fontSize: 12.sp,
            color: Color(0xFF6B8E8A),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            fontFamily: FontFamily.poppins,
            fontSize: 12.sp,
            color: Color(0xFF6B8E8A),
          ),
        ),
      ],
    );
  }
}
