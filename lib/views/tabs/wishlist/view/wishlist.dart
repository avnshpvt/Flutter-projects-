import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:b2b_souq/widgets/productcard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = const [
      ProductCard(
        name: 'Beetroot',
        qty: '10 Kg',
        price: 'BD: 14.000',
        isFavorite: false,
      ),
      ProductCard(
        name: 'Avocado',
        qty: '20 Kg',
        price: 'BD: 20.000',
        isFavorite: false,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: false,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: false,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: false,
      ),
      ProductCard(
        name: 'Beef',
        qty: '50 Kg',
        price: 'BD: 100.000',
        isFavorite: false,
      ),
    ];

    return StackedHeaderScaffold(
      title: 'Wishlist',
      showBackButton: false,
      showBottomSheet: false,
      headerImage: 'assets/png/pattern.png',
      body: AnimationLimiter(
        child: MasonryGridView.count(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 48.h,
          crossAxisSpacing: 8,
          itemCount: items.length,
          itemBuilder: (context, index) {
            return AnimationConfiguration.staggeredList(
              position: index,
              duration: const Duration(milliseconds: 270),
              child: SlideAnimation(
                horizontalOffset: 30,
                child: FadeInAnimation(child: items[index]),
              ),
            );
          },
        ),
      ),
    );
  }
}
