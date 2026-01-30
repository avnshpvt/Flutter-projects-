import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:flutter_svg/svg.dart';

class OrderhistoryPage extends StatelessWidget {
  const OrderhistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return StackedHeaderScaffold(
      title: 'Order Details',
      showBackButton: true,
      bodyPadding:  EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
      headerImage: 'assets/png/pattern.png',
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 12.h),
            Container(
              width: double.infinity,
              // padding: const EdgeInsets.only(left: 16, right: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xffE5ECE8)),
              ),
              child: Column(
                children: [
                  SizedBox(height: 40.h),
                  Container(
                    width: 115.w,
                    height: 115.h,
                    decoration: BoxDecoration(
                      color: const Color(0xffD5EEB2).withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      "assets/svg/truck.svg",
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                   SizedBox(height: 12.h),
                   Text(
                    'Order #1688068',
                    style: TextStyle(fontWeight: FontWeight.w600, fontFamily: FontFamily.poppins ,fontSize: 15.sp),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '12 Aug 2025, 02:06 PM',
                    style: TextStyle(
                      fontWeight: FontWeight.w400, fontFamily: FontFamily.poppins ,fontSize: 12.sp,
                      color: Colors.black.withValues(alpha: 0.55),
                    ),
                  ),
                  const SizedBox(height: 35),
                  _InfoRow('Order Status', 'Delivered'),
                  _Divider(),
                  _InfoRow('Supplier', 'Al Zayani Farms – HIDD'),
                  _Divider(),
                  _InfoRow(
                    'Delivery Address',
                    'Shop 24, Manama Souq\nManama, Bahrain',
                    alignTop: true,
                  ),
                  _Divider(),
                  _InfoRow('Payment Method', 'Cash on Delivery'),
                  const SizedBox(height: 24),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 16),
                      child: Text(
                        'Products',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _ProductRow('Tomato', '50 Kg x 1', 'BD 25.000'),
                  _ProductRow('Potato', '30 Kg x 2', 'BD 17.500'),

                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xffF7FAF8),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xffE5ECE8)),
                      ),
                      child: Column(
                        children: [
                          _AmountRow('Subtotal', 'BD 42.000'),
                          const SizedBox(height: 8),
                          _AmountRow('Delivery Fee', 'BD 0.500'),
                          const SizedBox(height: 12),
                          DottedDivider(),
                          const SizedBox(height: 12),
                          _AmountRow('Total', 'BD 42.500', highlight: true),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    height: 50,
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0xffE5ECE8))),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                 Icon(
                                  Icons.download_outlined,
                                  size: 20.sp,
                                  color: Color(0xff245C4C),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'INVOICE',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xff245C4C),
                                     fontFamily: FontFamily.poppins ,fontSize: 12.sp
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Container(width: 1, color: const Color(0xffE5ECE8)),
                        Expanded(
                          child: InkWell(
                            onTap: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  'assets/svg/repeat.svg',
                                  width: 20.w,
                                  height: 20.h,
                                  color: const Color(0xffC97B63),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'REORDER',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xffC97B63),
                                    fontFamily: FontFamily.poppins ,fontSize: 12.sp
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool alignTop;

  const _InfoRow(this.label, this.value, {this.alignTop = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.only(left: 16.w, right: 16.w),
      child: Row(
        crossAxisAlignment: alignTop
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: Colors.black.withValues(alpha: 0.6),fontWeight: FontWeight.w400, fontFamily: FontFamily.poppins ,fontSize: 12.sp),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style:  TextStyle(fontWeight: FontWeight.w600, fontFamily: FontFamily.poppins ,fontSize: 12.sp),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductRow extends StatelessWidget {
  final String name;
  final String qty;
  final String price;

  const _ProductRow(this.name, this.qty, this.price);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style:  TextStyle(fontWeight: FontWeight.w600, fontFamily: FontFamily.poppins ,fontSize: 13.sp)),
                 SizedBox(height: 2.h),
                Text(
                  qty,
                  style: TextStyle(color: Colors.black.withValues(alpha: 0.55),fontWeight: FontWeight.w400, fontFamily: FontFamily.poppins ,fontSize: 12.sp),
                ),
              ],
            ),
          ),
          Text(price, style:  TextStyle(fontWeight: FontWeight.w600, fontFamily: FontFamily.poppins ,fontSize: 13.sp)),
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _AmountRow(this.label, this.value, {this.highlight = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontWeight: highlight ? FontWeight.w600 : FontWeight.w400,
              fontFamily: FontFamily.poppins ,fontSize: 12.sp
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w600,
           fontFamily: FontFamily.poppins,
            color: highlight ? const Color(0xff245C4C) : null,
            fontSize: highlight ? 20.sp : 12.sp,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Container(height: 1, color: const Color(0xffE5ECE8)),
    );
  }
}

class DottedDivider extends StatelessWidget {
  final double height;
  final Color color;
  final double dashWidth;
  final double dashSpace;

  const DottedDivider({
    super.key,
    this.height = 0.8,
    this.color = Colors.black26,
    this.dashWidth = 6,
    this.dashSpace = 2.5,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: CustomPaint(
        painter: _DottedDividerPainter(
          color: color,
          dashWidth: dashWidth,
          dashSpace: dashSpace,
        ),
      ),
    );
  }
}

class _DottedDividerPainter extends CustomPainter {
  final Color color;
  final double dashWidth;
  final double dashSpace;

  _DottedDividerPainter({
    required this.color,
    required this.dashWidth,
    required this.dashSpace,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.height;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
