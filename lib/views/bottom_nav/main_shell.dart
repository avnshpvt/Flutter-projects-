import 'package:b2b_souq/views/bottom_nav/pillbottom_nav.dart';
import 'package:b2b_souq/views/tabs/cart/view/cart.dart';
import 'package:b2b_souq/views/tabs/home/view/home.dart';
import 'package:b2b_souq/views/tabs/profile/view/profile.dart';
import 'package:b2b_souq/views/tabs/store/view/store.dart';
import 'package:b2b_souq/views/tabs/wishlist/view/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(),
      CartScreen(),
      Storehistory(),
      WishlistScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      body: pages[currentIndex],

      bottomSheet: Container(
        width: double.infinity,
        padding: EdgeInsets.fromLTRB(0, 10.h, 0, 20.h),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22),
            topRight: Radius.circular(22),
          ),
          boxShadow: [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 5,
              offset: Offset(0, 0),
            ),
          ],
        ),
        child: PillBottomNav(
          activeIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}
