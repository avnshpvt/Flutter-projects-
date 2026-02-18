import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CartData> cartItems = [
      CartData('Beetroot', '10 Kg', 'BD: 14.000', 'assets/png/6658 1.png'),
      CartData('Avocado', '20 Kg', 'BD: 20.000', 'assets/png/6658 1.png'),
      CartData('Tomato', '10 Kg', 'BD: 20.000', 'assets/png/6658 1.png'),
      CartData('Potato', '50 Kg', 'BD: 100.000', 'assets/png/6658 1.png'),
    ];

    return StackedHeaderScaffold(
      title: 'Cart',
      showBackButton: false,
      showBottomSheet: false,
      headerImage: 'assets/png/pattern.png',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ✅ NO ANIMATION HERE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Your cart',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
              Text(
                '4 Items',
                style: TextStyle(
                  color: Colors.grey,
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ),

          AnimationLimiter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 350),
                childAnimationBuilder: (widget) => SlideAnimation(
                  horizontalOffset: 30,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  ListView.separated(
                    padding: EdgeInsets.only(top: 10.h),
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: cartItems.length,
                    separatorBuilder: (_, __) =>
                        Divider(color: Colors.grey.shade300, thickness: 1),
                    itemBuilder: (context, index) {
                      final item = cartItems[index];
                      return CartItem(
                        name: item.name,
                        qty: item.qty,
                        price: item.price,
                        image: item.image,
                      );
                    },
                  ),

                  const SizedBox(height: 12),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Add more items',
                      style: TextStyle(
                        color: Color(0xFFB47A64),
                        fontFamily: FontFamily.poppins,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  Stack(
                    alignment: Alignment.bottomCenter,
                    clipBehavior: Clip.none,
                    children: [
                      CustomPaint(
                        painter: DottedBorderPainter(
                          color: const Color(0xFFB47A64),
                          radius: 16.r,
                          dashWidth: 6,
                          dashSpace: 4,
                          strokeWidth: 1.2,
                        ),
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 28.h),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFBE8C2),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12.w,
                                      vertical: 6.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFB47A64),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      'Savings corner',
                                      style: TextStyle(
                                        fontFamily: FontFamily.poppins,
                                        color: Colors.white,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.sp,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    'Offer ends in 00:24 Mins',
                                    style: TextStyle(
                                      fontFamily: FontFamily.poppins,
                                      fontSize: 12.sp,
                                      color: Color(0xFF6B4A3B),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              const SavingRow('Onion', '30 Kg', 'BD 28.000'),
                              const SavingRow('Tomato', '30 Kg', 'BD 32.000'),
                              const SavingRow('Brinjal', '20 Kg', 'BD 24.000'),
                            ],
                          ),
                        ),
                      ),

                      // Positioned(
                      //   bottom: -22,
                      //   child: Container(
                      //     height: 44,
                      //     width: 44,
                      //     decoration: BoxDecoration(
                      //       color: Colors.white,
                      //       shape: BoxShape.circle,
                      //       border: Border.all(
                      //         color: const Color(0xFFB47A64),
                      //         width: 4,
                      //       ),
                      //     ),
                      //     child: const Icon(
                      //       Icons.add,
                      //       color: Color(0xFFB47A64),
                      //       size: 22,
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomSheet: Row(
        children: [
          Container(
            height: 52,
            width: 52,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFB47A64)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: Color(0xFFB47A64),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB47A64),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'PLACE ORDER 28.000',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DottedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;
  final double radius;

  DottedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashSpace,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );

    final path = Path()..addRRect(rrect);
    final metrics = path.computeMetrics().first;

    double distance = 0;
    while (distance < metrics.length) {
      final len = dashWidth;
      canvas.drawPath(metrics.extractPath(distance, distance + len), paint);
      distance += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class CartItem extends StatelessWidget {
  final String name;
  final String qty;
  final String price;
  final String image;

  const CartItem({
    super.key,
    required this.name,
    required this.qty,
    required this.price,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          CircleAvatar(radius: 22.r, backgroundImage: AssetImage(image)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                    color: Color(0xFF3CAAAE),
                  ),
                ),
                Text(
                  qty,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.grey,
                    fontFamily: FontFamily.poppins,
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 32.h,
            width: 100.w,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.remove, size: 16.sp),
                Text(
                  '10 Kg',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontFamily: FontFamily.poppins,
                    fontSize: 12.sp,
                  ),
                ),
                Icon(Icons.add, size: 16.sp),
              ],
            ),
          ),
          SizedBox(width: 15.w),
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}

class CartData {
  final String name;
  final String qty;
  final String price;
  final String image;

  CartData(this.name, this.qty, this.price, this.image);
}

class SavingRow extends StatelessWidget {
  final String name;
  final String qty;
  final String price;

  const SavingRow(this.name, this.qty, this.price, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              name,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: FontFamily.poppins,
                fontSize: 12.sp,
              ),
            ),
          ),
          Text(
            qty,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
            ),
          ),
          SizedBox(width: 40.w),
          Text(
            price,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
            ),
          ),
        ],
      ),
    );
  }
}
