import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

enum ProductCardLayout { grid, carousel }

class ProductCard extends StatelessWidget {
  final String name;
  final String qty;
  final String price;
  final bool isFavorite;
  final VoidCallback? onTap;
  final ProductCardLayout layout;

  const ProductCard({
    super.key,
    required this.name,
    required this.qty,
    required this.price,
    this.isFavorite = false,
    this.onTap,
    this.layout = ProductCardLayout.grid,
  });

  bool get isCarousel => layout == ProductCardLayout.carousel;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(8.w, 8.h, 8.w, 32.h),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                spreadRadius: 2,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isFavorite)
                Align(
                  alignment: Alignment.topRight,
                  child: Icon(Icons.favorite_border, size: 20.sp),
                ),
              if (!isFavorite) SizedBox(width: 130.w),
              Container(
                height: 57.h,
                width: 55.w,
                decoration: const BoxDecoration(shape: BoxShape.circle),
                clipBehavior: Clip.hardEdge,
                child: Image.asset('assets/png/6658 1.png', fit: BoxFit.cover),
              ),
              SizedBox(height: 5.h),
              Text(
                name,
                style: TextStyle(
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: isCarousel
                      ? const Color(0xFFB47A64)
                      : const Color(0xFF3CAAAE),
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
              SizedBox(height: 6.h),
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
          bottom: isCarousel ? 5 : -35.h,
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
                  isCarousel ? "assets/svg/bag.svg" : "assets/svg/cart.svg",
                  height: 22.h,
                  width: 22.w,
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
    );
  }
}
