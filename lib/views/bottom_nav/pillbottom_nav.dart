import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PillBottomNav extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onTap;

  const PillBottomNav({
    super.key,
    required this.activeIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Color(0x33000000),
            blurRadius: 3,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _NavItem(
            svg: 'assets/svg/home.svg',
            isActive: activeIndex == 0,
            onTap: () => onTap(0),
          ),
          _NavItem(
            svg: 'assets/svg/cart.svg',
            badge: '4',
            isActive: activeIndex == 1,
            onTap: () => onTap(1),
          ),
          _NavItem(
            svg: 'assets/svg/report.svg',
            isActive: activeIndex == 2,
            onTap: () => onTap(2),
          ),
          _NavItem(
            svg: 'assets/svg/wishlist.svg',
            isActive: activeIndex == 3,
            onTap: () => onTap(3),
          ),
          _NavItem(
            svg: 'assets/svg/profile.svg',
            isActive: activeIndex == 4,
            onTap: () => onTap(4),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String svg;
  final bool isActive;
  final VoidCallback onTap;
  final String? badge;

  const _NavItem({
    required this.svg,
    required this.isActive,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 50.h,
            width: 50.w,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xFFBA8674) : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: SvgPicture.asset(
                svg,
                height: 22,
                width: 22,
                fit: BoxFit.scaleDown,
                colorFilter: ColorFilter.mode(
                  isActive ? Colors.white : const Color(0xFF6F8F91),
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          if (badge != null)
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4C430),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  badge!,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
