import 'package:b2b_souq/views/order_successful/view/order_successful.dart';
import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductDetailsScaffold(
      title: 'Order Details',
      headerImage: 'assets/png/pattern.png',
      images: const [
        'assets/png/beetroot1.png',
        'assets/png/beetroot2.png',
        'assets/png/beetroot3.png',
        'assets/png/beetroot4.png',
      ],
      topRightAction: const CircleAvatar(
        backgroundColor: Colors.white,
        child: Icon(Icons.favorite_border, color: Color(0xFF1B6F6A)),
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
                 Get.to(() => const OrderSuccessScreen());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFB47A64),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text(
                'CHECK OUT 28.000      ➝',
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
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 6),
          const Text(
            'Beetroot',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B6F6A),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF7D8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text('Vegetables', style: TextStyle(fontSize: 12)),
          ),
          const SizedBox(height: 12),
          const Text(
            'BD: 26.000',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),

          const SizedBox(height: 14),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFF7E9896)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.remove, size: 18),
                SizedBox(width: 14),
                Text('20 Kg', style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(width: 14),
                Icon(Icons.add, size: 18),
              ],
            ),
          ),

          const SizedBox(height: 22),

          _SectionTile(
            title: 'Delivery Location',
            subtitle:
                'Al Noor Restaurant\nBlock 318, Hoora, Manama,\nKingdom of Bahrain',
            icon: Icons.location_on_outlined,
          ),

          const SizedBox(height: 14),

          _SectionTile(
            title: 'Payment Method',
            subtitle: 'Cash on Delivery (COD)',
            icon: Icons.payments_outlined,
          ),

          const SizedBox(height: 18),

          Align(
            alignment: Alignment.centerLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                _PriceRow('Sub total', 'BD: 26.000'),
                SizedBox(height: 6),
                _PriceRow('Shipping Cost', 'BD: 2.000'),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Divider(
            color: Color(0xff5E7A7B).withValues(alpha: 0.2),
            thickness: 1,
            indent: 0,
            endIndent: 0,
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Total:', style: TextStyle(fontWeight: FontWeight.w600)),
              Text(
                'BD: 28.000',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: Color(0xff445C5D),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Divider(
            color: Color(0xff5E7A7B).withValues(alpha: 0.2),
            thickness: 1,
            indent: 0,
            endIndent: 0,
          ),
        ],
      ),
    );
  }
}

class _SectionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _SectionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF6B8E8A)),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
              ),
            ],
          ),
        ),
        const Icon(Icons.keyboard_arrow_down),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;

  const _PriceRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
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
