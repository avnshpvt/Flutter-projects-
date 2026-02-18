import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/views/tabs/cart/view/cart.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductDetailsScaffold(
      title: 'Product Details',
      headerImage: 'assets/png/pattern.png',
      images: const [
        'assets/png/beetroot1.png',
        'assets/png/beetroot2.png',
        'assets/png/beetroot3.png',
        'assets/png/beetroot4.png',
      ],
      topRightAction: CircleAvatar(
        radius: 16.r,
        backgroundColor: Colors.white,
        child: Icon(
          Icons.favorite_border,
          size: 18.sp,
          color: Color(0xFF1B6F6A),
        ),
      ),
      bottomSheet: Row(
        children: [
          Container(
            height: 48.h,
            width: 48.w,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF7E9896)),
              borderRadius: BorderRadius.circular(12.r),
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
                context.pushNamed(orderdetailsRoute);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB47A64),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                padding: EdgeInsets.symmetric(vertical: 14.h),
              ),
              child: Text(
                'PROCEED      ➝',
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
      body: AnimationLimiter(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 300),
            childAnimationBuilder: (widget) => SlideAnimation(
              horizontalOffset: 70.0,
              child: FadeInAnimation(child: widget),
            ),
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 22.r,
                    backgroundImage: const AssetImage(
                      'assets/png/beetroot1.png',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Beetroot',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontFamily: FontFamily.poppins,
                            fontSize: 19.sp,
                            color: const Color(0xFF3CAAAE),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xFFEAF7D8),
                            borderRadius: BorderRadius.circular(16.r),
                            border: Border.all(
                              color: const Color(
                                0xFF688384,
                              ).withValues(alpha: 0.5),
                            ),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 3.h,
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
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'BD: 14.000',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontFamily: FontFamily.poppins,
                          fontSize: 19.sp,
                        ),
                      ),
                      Text(
                        '10 Kg',
                        style: TextStyle(
                          color: const Color(0xFF6B8E8A),
                          fontWeight: FontWeight.w500,
                          fontFamily: FontFamily.poppins,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 10.h),
              Divider(
                color: const Color(0xff5E7A7B).withValues(alpha: 0.2),
                thickness: 1,
              ),
              const SizedBox(height: 10),

              Text(
                'Product Highlights',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              SizedBox(height: 8.h),
              _bullet('Farm fresh and cleaned'),
              _bullet('Ideal for salads, juices & curry bases'),
              _bullet('Sourced daily from local farms'),

              const SizedBox(height: 16),

              Text(
                'Packaging & Storage',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              const SizedBox(height: 8),
              _bullet('Packed in breathable sacks'),
              _bullet('Keep in a cool, dry place'),
              _bullet('Shelf life: 4–5 days refrigerated'),

              const SizedBox(height: 16),

              Text(
                'Supplier Info',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              const SizedBox(height: 8),

              Row(
                children: [
                  CircleAvatar(
                    radius: 22.r,
                    backgroundImage: const AssetImage(
                      'assets/png/beetroot1.png',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Al Zayani Farms',
                          style: TextStyle(
                            color: const Color(0xFFB47A64),
                            fontWeight: FontWeight.w500,
                            fontFamily: FontFamily.poppins,
                            fontSize: 12.sp,
                          ),
                        ),
                        Text(
                          'Warehouse 18, Sitra Industrial Area,\nBlock 623, Road 410.',
                          style: TextStyle(
                            fontWeight: FontWeight.w400,
                            fontFamily: FontFamily.poppins,
                            fontSize: 10.sp,
                            color: const Color(0xFF6B8E8A),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          Text(
                            '4.9',
                            style: TextStyle(
                              fontWeight: FontWeight.w500,
                              fontFamily: FontFamily.poppins,
                              fontSize: 16.sp,
                            ),
                          ),
                          SizedBox(width: 8),
                          const Icon(Icons.star, color: Colors.amber, size: 16),
                        ],
                      ),
                      Text(
                        '634 Reviews',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontFamily: FontFamily.poppins,
                          fontSize: 10.sp,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 16.h),

              Text(
                'Availability',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '• In Stock',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 12.sp,
                ),
              ),
              const SizedBox(height: 4),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Next Restock:',
                    style: TextStyle(
                      color: const Color(0xFF6B8E8A),
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                      fontSize: 12.sp,
                    ),
                  ),
                  Text(
                    'Every morning by 6:00 AM',
                    style: TextStyle(
                      color: const Color(0xFF6B8E8A),
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              CustomPaint(
                painter: DottedBorderPainter(
                  color: const Color(0xFFB47A64),
                  radius: 16,
                  dashWidth: 6,
                  dashSpace: 4,
                  strokeWidth: 1.2,
                ),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFBE8C2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFB47A64),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'Bulk Discount Offers',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.poppins,
                                fontSize: 13.sp,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      const SavingRow('Onion', '30 Kg', 'BD 28.000'),
                      const SavingRow('Tomato', '30 Kg', 'BD 32.000'),
                      const SavingRow('Brinjal', '20 Kg', 'BD 24.000'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(Icons.circle, size: 6.sp, color: Color(0xFF6B8E8A)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: Color(0xFF6B8E8A),
                fontWeight: FontWeight.w400,
                fontFamily: FontFamily.poppins,
                fontSize: 12.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
