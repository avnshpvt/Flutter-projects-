import 'package:b2b_souq/widgets/customepage2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ProductDetailsScaffold(
      title: 'Profile',
      showBackButton: false,
      headerImage: 'assets/png/pattern.png',
      images: const ['assets/png/restaurant (2).png'],
      topRightAction: CircleAvatar(
        radius: 18,
        backgroundColor: Colors.white,
        child: SvgPicture.asset(
          "assets/svg/edit (2).svg",
          height: 18,
          width: 18,
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 8),
          const Text(
            'Al Noor Restaurant',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B6F6A),
            ),
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE3EAE9)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _StatItem(value: '5', label: 'Total Ordered'),
                _StatItem(value: '25', label: 'Completed', active: true),
                _StatItem(value: '4', label: 'Cancelled'),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE3EAE9)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Account Details',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 12),
                _KeyValue('Customer ID', 'ID569823'),
                _KeyValue('Account Created', '08-04-2025, 11:43 PM'),
                Divider(height: 28),
                Text('Address', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 6),
                Text(
                  'Al Noor Restaurant\nBlock 318, Hoora, Manama, Kingdom of Bahrain',
                  style: TextStyle(color: Color(0xFF6B8E8A)),
                ),
                SizedBox(height: 10),
                Text(
                  'Building 154, Road 70, Block 321, Gudaibiya,\nManama, Kingdom of Bahrain',
                  style: TextStyle(color: Color(0xFF6B8E8A)),
                ),
                Divider(height: 28),
                Text(
                  'Mobile number',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 6),
                Text('+973 39687409'),
                Divider(height: 28),
                Text('Email Id', style: TextStyle(fontWeight: FontWeight.w700)),
                SizedBox(height: 6),
                Text('alnoor.restaurant@gmail.com'),

                Divider(height: 28),
                Text('Delete Account', style: TextStyle(color: Colors.red)),
              ],
            ),
          ),
          SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final bool active;

  const _StatItem({
    required this.value,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: active ? const Color(0xFF1B6F6A) : Colors.black,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Color(0xFF6B8E8A)),
        ),
      ],
    );
  }
}

class _KeyValue extends StatelessWidget {
  final String keyText;
  final String valueText;

  const _KeyValue(this.keyText, this.valueText);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(keyText, style: const TextStyle(color: Color(0xFF6B8E8A))),
        Text(valueText),
      ],
    );
  }
}
