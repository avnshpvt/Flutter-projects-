import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StackedHeaderScaffold(
      title: 'Order Details',
      headerImage: 'assets/png/pattern.png',
      showBackButton: true,
      showBottomSheet: true,

      bottomSheet: ElevatedButton(
        onPressed: () {
          context.goNamed(homeRoute);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFB47A64),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14.r),
          ),
          padding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        child: Text(
          'DONE',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
            fontFamily: FontFamily.poppins,
            fontSize: 16.sp,
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 30.h),

          Column(
            children: [
              Container(
                height: 115.h,
                width: 115.w,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F7E8),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  "assets/svg/truck.svg",
                  fit: BoxFit.scaleDown,
                ),
              ),

              SizedBox(height: 14.h),

              Text(
                'Thank you,\nAl Noor Restaurant',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: FontFamily.poppins,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF3CAAAE),
                ),
              ),

              SizedBox(height: 6.h),

              Text(
                'Your order is on the way.',
                style: TextStyle(
                  color: Color(0xFF6B8E8A),
                  fontFamily: FontFamily.poppins,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),

              SizedBox(height: 20.h),

              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.sp),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(color: const Color(0xFFE3EAE9)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Summary',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins,
                        fontSize: 14.sp,
                      ),
                    ),

                    SizedBox(height: 12.h),

                    _row('Order ID:', '#RQ4125'),
                    _row('Order Date and Time:', '02-08-2025, 11:43 PM'),

                    Divider(height: 28.h),

                    Text(
                      'Delivering to:',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins,
                        fontSize: 14.sp,
                      ),
                    ),

                    Text(
                      'Al Noor Restaurant\n'
                      'Block 318, Hoora, Manama,\n'
                      'Kingdom of Bahrain',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Color(0xFF6B8E8A),
                        fontFamily: FontFamily.poppins,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Divider(height: 28.h),

                    Text(
                      'Payment Method:',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins,
                        fontSize: 14.sp,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        Icon(Icons.payments_outlined, size: 16.sp),
                        SizedBox(width: 6),
                        Text(
                          'Cash on Delivery (COD)',
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: Color(0xFF6B8E8A),
                            fontFamily: FontFamily.poppins,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),

                    Divider(height: 28.h),

                    Text(
                      'Order Info',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins,
                        fontSize: 14.sp,
                      ),
                    ),

                    SizedBox(height: 10.h),

                    _priceRow('Sub total:', 'BD: 26.000'),
                    SizedBox(height: 6),
                    _priceRow('Shipping Cost:', 'BD: 2.000'),

                    Divider(height: 24.h),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total:',
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontFamily: FontFamily.poppins,
                            fontSize: 12.sp,
                          ),
                        ),
                        Text(
                          'BD: 28.000',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 24.sp,
                            fontFamily: FontFamily.poppins,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 18.h),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.receipt_long_outlined),
                      label: const Text('ORDERS'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF6B8E8A),
                        side: const BorderSide(color: Color(0xFFE3EAE9)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.refresh),
                      label: const Text('REPEAT'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFB47A64),
                        side: const BorderSide(color: Color(0xFFE3EAE9)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  static Widget _row(String left, String right) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            left,
            style: TextStyle(
              fontSize: 12.sp,
              color: Color(0xFF6B8E8A),
              fontFamily: FontFamily.poppins,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            right,
            style: TextStyle(
              fontSize: 12.sp,
              color: Color(0xFF6B8E8A),
              fontFamily: FontFamily.poppins,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _priceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12.sp,
            color: Color(0xFF6B8E8A),
            fontFamily: FontFamily.poppins,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12.sp,
            color: Color(0xFF6B8E8A),
            fontFamily: FontFamily.poppins,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
