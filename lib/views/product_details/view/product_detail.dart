import 'package:b2b_souq/views/order_deatils/view/order_details.dart';
import 'package:b2b_souq/views/tabs/cart/view/cart.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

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
      topRightAction: const CircleAvatar(
        radius: 16,
        backgroundColor: Colors.white,
        child: Icon(Icons.favorite_border, size: 18, color: Color(0xFF1B6F6A)),
      ),
      bottomSheet: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF7E9896)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: SvgPicture.asset(
              "assets/svg/compare.svg",
              fit: BoxFit.scaleDown,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => const OrderDetailsScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB47A64),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'PROCEED      ➝',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage('assets/png/beetroot1.png'),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Beetroot',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1B6F6A),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 4),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF7D8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        'Vegetables',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: const [
                  Text(
                    'BD: 14.000',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  Text('10 Kg', style: TextStyle(color: Color(0xFF6B8E8A))),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(
            color: Color(0xff5E7A7B).withValues(alpha: 0.2),
            thickness: 1,
            indent: 0,
            endIndent: 0,
          ),
          const SizedBox(height: 10),
          const Text(
            'Product Highlights',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _bullet('Farm fresh and cleaned'),
          _bullet('Ideal for salads, juices & curry bases'),
          _bullet('Sourced daily from local farms'),

          const SizedBox(height: 16),
          const Text(
            'Packaging & Storage',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          _bullet('Packed in breathable sacks'),
          _bullet('Keep in a cool, dry place'),
          _bullet('Shelf life: 4–5 days refrigerated'),

          const SizedBox(height: 16),
          const Text(
            'Supplier Info',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: AssetImage('assets/png/beetroot1.png'),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Al Zayani Farms',
                      style: TextStyle(
                        color: Color(0xFFB47A64),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'Warehouse 18, Sitra Industrial Area,\nBlock 623, Road 410.',
                      style: TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
                    ),
                  ],
                ),
              ),
              Column(
                children: const [
                  Row(
                    children: [
                      Text(
                        '4.9',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                    ],
                  ),

                  Text('634 Reviews', style: TextStyle(fontSize: 11)),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Text(
            'Availability',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 6),
          const Text('• In Stock'),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Next Restock:',
                style: TextStyle(color: Color(0xFF6B8E8A), fontSize: 12),
              ),
              const Text(
                'Every morning by 6:00 AM',
                style: TextStyle(color: Color(0xFF6B8E8A), fontSize: 12),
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
                        child: const Text(
                          'Bulk Discount Offers',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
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
        ],
      ),
    );
  }

  static Widget _bullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 6, color: Color(0xFF6B8E8A)),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(color: Color(0xFF6B8E8A))),
          ),
        ],
      ),
    );
  }
}
