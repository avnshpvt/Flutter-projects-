import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProductCard extends StatelessWidget {
  final String name;
  final String qty;
  final String price;
  final bool isFavorite;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.name,
    required this.qty,
    required this.price,
    this.isFavorite = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160.w,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 70.h),
            padding: const EdgeInsets.fromLTRB(8, 8, 8, 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                if (isFavorite)
                  const Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.favorite_border, size: 20),
                  ),
                if (!isFavorite) const SizedBox(height: 22),
                Container(
                  height: 57.h,
                  width: 55.w,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset(
                    'assets/png/6658 1.png',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  name,
                  style: TextStyle(
                    fontFamily: FontFamily.poppins,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFB47A64),
                  ),
                ),
                Text(
                  qty,
                  style: TextStyle(
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF6B8E8A),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: TextStyle(
                    fontFamily: FontFamily.poppins,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF5E7A7B),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 30.h,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                height: 55.h,
                width: 55.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4C7),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    "assets/svg/bag.svg",
                    height: 25.h,
                    width: 25.w,
                    colorFilter: const ColorFilter.mode(
                      Color(0xFF6B8E8A),
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
