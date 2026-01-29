import 'package:b2b_souq/views/bottom_nav/main_shell.dart';
import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StackedHeaderScaffold(
      title: 'Order Details',
      headerImage: 'assets/png/pattern.png',
      showBackButton: true,
      showBottomSheet: true,

      bottomSheet: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Get.offAll(() => const MainShell(), arguments: 0);
            
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB47A64),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: const Text(
            'DONE',
            style: TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
          ),
        ),
      ),

      body: Column(
        children: [
          const SizedBox(height: 30),

          Column(
            children: [
              Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFFF1F7E8),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(
                  "assets/svg/truck.svg",
                  fit: BoxFit.scaleDown,
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                'Thank you,\nAl Noor Restaurant',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B6F6A),
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Your order is on the way.',
                style: TextStyle(color: Color(0xFF6B8E8A)),
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFE3EAE9)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Order Summary',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    const SizedBox(height: 12),

                    _row('Order ID:', '#RQ4125'),
                    _row('Order Date and Time:', '02-08-2025, 11:43 PM'),

                    const Divider(height: 28),

                    const Text(
                      'Delivering to:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Al Noor Restaurant\n'
                      'Block 318, Hoora, Manama,\n'
                      'Kingdom of Bahrain',
                      style: TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
                    ),

                    const Divider(height: 28),

                    const Text(
                      'Payment Method:',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: const [
                        Icon(Icons.payments_outlined, size: 16),
                        SizedBox(width: 6),
                        Text(
                          'Cash on Delivery (COD)',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF6B8E8A),
                          ),
                        ),
                      ],
                    ),

                    const Divider(height: 28),

                    const Text(
                      'Order Info',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),

                    const SizedBox(height: 10),

                    _priceRow('Sub total:', 'BD: 26.000'),
                    const SizedBox(height: 6),
                    _priceRow('Shipping Cost:', 'BD: 2.000'),

                    const Divider(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Total:',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          'BD: 28.000',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 22,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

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
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
          ),
          Text(
            right,
            style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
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
          style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
        ),
      ],
    );
  }
}
