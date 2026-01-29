import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:b2b_souq/widgets/productcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ProductCard(
        name: 'Beetroot',
        qty: '10 Kg',
        price: 'BD: 14.000',
        isFavorite: true,
      ),
      ProductCard(
        name: 'Avocado',
        qty: '20 Kg',
        price: 'BD: 20.000',
        isFavorite: true,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: true,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: true,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: true,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: true,
      ),
    ];

    return StackedHeaderScaffold(
      title: 'Wishlist',
      showBackButton: false,
      showBottomSheet: false,
      headerImage: 'assets/png/pattern.png',
      body: GridView.builder(
        padding: EdgeInsets.zero,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 16,
          mainAxisSpacing: 0,
          childAspectRatio: 0.38.h,
        ),
        itemBuilder: (context, index) {
          return items[index];
        },
      ),
    );
  }
}
