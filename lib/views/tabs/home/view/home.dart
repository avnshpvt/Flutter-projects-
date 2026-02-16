import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/widgets/productcard.dart';
import 'package:b2b_souq/widgets/rotatecatgory.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      body: Column(
        children: [
          SizedBox(
            height: 330.h,
            child: Stack(
              alignment: Alignment.topCenter,
              children: [
                ClipPath(
                  clipper: HeaderClipper(),
                  child: SizedBox(
                    height: 255.h,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Image.asset(
                          'assets/png/pattern.png',
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                        Positioned(
                          top: 35.h,
                          left: 16.w,
                          right: 16.w,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: 45.h,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                        'assets/svg/search2.svg',
                                        height: 20.h,
                                        width: 20.w,
                                      ),
                                      SizedBox(width: 16.w),
                                      Text(
                                        'Search anything',
                                        style: TextStyle(
                                          fontSize: 13.sp,
                                          color: Color(0xff445C5D),
                                          fontFamily: FontFamily.poppins,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                height: 45.h,
                                width: 44.w,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: SvgPicture.asset(
                                  'assets/svg/notification.svg',
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          top: 100.h,
                          left: 0,
                          right: 0,
                          child: Column(
                            children: [
                              Text(
                                'You are here',
                                style: TextStyle(
                                  fontFamily: FontFamily.poppins,
                                  color: Color(0xffF8D58C),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Block 318 Hoora\nManama, Kingdom of Bahrain',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 12.sp,
                                  color: Color(0xffB9E97A),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20.h,
                  left: 0,
                  right: 0,
                  child: RotatingCategorySelector(
                    onCategoryTap: (index) {
                      if (index == 0) {
                        Get.toNamed('/meat');
                      } else if (index == 1) {
                        context.pushNamed(favoriteRoute);
                      } else if (index == 2) {
                        Get.toNamed('/vegetables');
                      }
                    },
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: EdgeInsets.only(left: 12.w, bottom: 16.h),
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'You might need',
                      style: TextStyle(
                        color: Color(0xff445C5D),
                        fontFamily: FontFamily.poppins,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: Text(
                        'See more',
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.poppins,
                          color: Color(0xFFBA8674),
                          fontSize: 12.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 220.h,
                  child: PageView.builder(
                    controller: PageController(viewportFraction: 0.37),
                    itemCount: 4,
                    padEnds: false,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      final items = [
                        ProductCard(
                          layout: ProductCardLayout.carousel,
                          name: 'Beetroot',
                          qty: '10 Kg',
                          price: 'BD: 14.000',
                          isFavorite: true,
                          onTap: () {
                            context.pushNamed(productDetailsRoute);
                          },
                        ),
                        ProductCard(
                          layout: ProductCardLayout.carousel,
                          name: 'Avocado',
                          qty: '20 Kg',
                          price: 'BD: 20.000',
                          isFavorite: true,
                        ),
                        ProductCard(
                          layout: ProductCardLayout.carousel,
                          name: 'Beef',
                          qty: '50 Kg',
                          price: 'BD: 100.000',
                          isFavorite: true,
                        ),
                        ProductCard(
                          layout: ProductCardLayout.carousel,
                          name: 'Kitchen Item',
                          qty: '10 Kg',
                          price: 'BD: 20.000',
                          isFavorite: true,
                        ),
                      ];

                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: items[index],
                      );
                    },
                  ),
                ),
                SizedBox(height: 15.h),

                Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFEAF7D8).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: const Color(0xFF7E9896)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(
                            horizontal: 18.h,
                            vertical: 14.w,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFF688384),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(10.r),
                            ),
                          ),
                          child: Text(
                            'Urgent Stock- limited Time Offers',
                            style: TextStyle(
                              fontFamily: FontFamily.poppins,
                              color: Colors.white,
                              fontSize: 14.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        Padding(
                          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 12.h),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(30),
                                child: Image.asset(
                                  'assets/png/6658 1.png',
                                  height: 60.h,
                                  width: 60.w,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Pottato (Grade A)',
                                      style: TextStyle(
                                        fontFamily: FontFamily.poppins,
                                        fontSize: 15.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF415E5C),
                                      ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Expiry in 2 Days',
                                      style: TextStyle(
                                        fontFamily: FontFamily.poppins,
                                        fontSize: 13.sp,
                                        color: Color(0xFF6B8E8A),
                                      ),
                                    ),
                                    Text(
                                      'Al Zayani Farms, HIDD',
                                      style: TextStyle(
                                        fontFamily: FontFamily.poppins,
                                        fontSize: 13.sp,
                                        color: Color(0xFF6B8E8A),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'BD: 20.000',
                                    style: TextStyle(
                                      fontFamily: FontFamily.poppins,
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF415E5C),
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    '50 Kg',
                                    style: TextStyle(
                                      fontFamily: FontFamily.poppins,
                                      fontSize: 14.sp,
                                      color: Color(0xFF6B8E8A),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: Color(0xFF7E9896),
                        ),

                        Container(
                          height: 50.h,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12.r),
                              bottomRight: Radius.circular(12.r),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextButton.icon(
                                  onPressed: () {},
                                  icon: SvgPicture.asset(
                                    "assets/svg/compare.svg",
                                    height: 20.h,
                                  ),
                                  label: Text(
                                    'COMPARE',
                                    style: TextStyle(
                                      fontFamily: FontFamily.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF6E8B8A),
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 1,
                                color: const Color(0xFF7E9896),
                              ),
                              Expanded(
                                child: TextButton.icon(
                                  onPressed: () {},
                                  icon: SvgPicture.asset(
                                    'assets/svg/cart.svg',
                                    colorFilter: const ColorFilter.mode(
                                      Color(0xFFB47A64),
                                      BlendMode.srcIn,
                                    ),
                                    height: 20.h,
                                  ),
                                  label: Text(
                                    'ADD TO CART',
                                    style: TextStyle(
                                      fontFamily: FontFamily.poppins,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFB47A64),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Container(
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 70);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 30,
      size.width,
      size.height - 70,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;

  const CategoryItem({
    super.key,
    required this.icon,
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFFFE1A8) : Colors.white,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            color: selected ? const Color(0xFF0F5E5A) : Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
