import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:flutter/material.dart';
import 'package:b2b_souq/widgets/customepage1.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

// import 'package:get/get_connect/http/src/utils/utils.dart';

enum OrderStatus { all, ongoing, completed, cancelled }

class Storehistory extends StatefulWidget {
  const Storehistory({super.key});

  @override
  State<Storehistory> createState() => _StorehistoryState();
}

class _StorehistoryState extends State<Storehistory> {
  OrderStatus selectedTab = OrderStatus.all;
  String searchQuery = '';

  void onTabChange(OrderStatus status) {
    setState(() => selectedTab = status);
  }

  void onSearch(String value) {
    setState(() => searchQuery = value.toLowerCase());
  }

  bool matchesSearch(String text) {
    return text.toLowerCase().contains(searchQuery);
  }

  @override
  Widget build(BuildContext context) {
    return StackedHeaderScaffold(
      title: 'Order History',
      showBackButton: false,
      showBottomSheet: false,
      headerImage: 'assets/png/pattern.png',
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 6.h),
            _Tabs(selected: selectedTab, onChanged: onTabChange),
            SizedBox(height: 14.h),
            _SearchBar(onChanged: onSearch),
            SizedBox(height: 16.h),
            AnimationLimiter(
              key: ValueKey(
                selectedTab,
              ), 
              child: Column(
                children: AnimationConfiguration.toStaggeredList(
                  duration: const Duration(milliseconds: 350),
                  childAnimationBuilder: (widget) => SlideAnimation(
                    horizontalOffset: 80.0,
                    child: FadeInAnimation(child: widget),
                  ),
                  children: [
                    if (selectedTab == OrderStatus.all ||
                        selectedTab == OrderStatus.completed)
                      if (matchesSearch('tomato potato al zayani'))
                        const _ProductOrderCard(),

                    SizedBox(height: 14.h),

                    if (selectedTab == OrderStatus.all ||
                        selectedTab == OrderStatus.ongoing)
                      if (matchesSearch('ac maintenance coolfix'))
                        const _ServiceOrderCard(),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}

class _Tabs extends StatelessWidget {
  final OrderStatus selected;
  final ValueChanged<OrderStatus> onChanged;

  const _Tabs({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.h,
      decoration: BoxDecoration(
        color: const Color(0xffF3F5F5),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          _TabItem(
            'All Orders',
            selected == OrderStatus.all,
            () => onChanged(OrderStatus.all),
          ),
          _TabItem(
            'Ongoing',
            selected == OrderStatus.ongoing,
            () => onChanged(OrderStatus.ongoing),
          ),
          _TabItem(
            'Completed',
            selected == OrderStatus.completed,
            () => onChanged(OrderStatus.completed),
          ),
          _TabItem(
            'Cancelled',
            selected == OrderStatus.cancelled,
            () => onChanged(OrderStatus.cancelled),
          ),
        ],
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _TabItem(this.text, this.selected, this.onTap);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.all(4),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? const Color(0xffEAF2EE) : Colors.transparent,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
              color: selected ? const Color(0xff245C4C) : Colors.black54,
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const _SearchBar({required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 46.h,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 0.h),
      decoration: BoxDecoration(
        color: const Color(0xffF6F8F8),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          SvgPicture.asset('assets/svg/search2.svg', height: 20.h, width: 20.w),
          SizedBox(width: 8.w),
          Expanded(
            child: TextField(
              cursorColor: const Color(0xff445C5D),
              onChanged: onChanged,
              decoration: InputDecoration(
                hintText: 'Search by Order ID, Product, or Supplier',
                border: InputBorder.none,
                hintStyle: TextStyle(
                  color: Color(0xff445C5D),
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  fontSize: 12.sp,
                ),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          VerticalDivider(width: 1.w),
          SizedBox(width: 12.w),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Filter clicked')));
            },
            child: Icon(Icons.tune, size: 20.sp, color: Color(0xff338286)),
          ),
        ],
      ),
    );
  }
}

class _ProductOrderCard extends StatelessWidget {
  const _ProductOrderCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.pushNamed(orderhistoryRoute);
      },
      child: _Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _HeaderRow(
              title: 'Order ID: #ORD-45872',
              chipText: 'Delivered',
              chipColor: Color(0xffE6F4F1),
              textColor: Color(0xff245C4C),
            ),
            SizedBox(height: 4.h),
            Text(
              'Order Date: 12 Aug 2025',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: FontFamily.poppins,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Supplier: Al Zayani Farms - HIDD',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontFamily: FontFamily.poppins,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(height: 14.h),
            DottedDivider(),
            SizedBox(height: 10.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Column(
                //   children: const [
                //     _ItemRow('assets/png/6658 1.png', 'Tomato – 50 Kg'),
                //     SizedBox(height: 8),
                //     _ItemRow('assets/png/6658 1.png', 'Potato – 30 Kg'),
                //   ],
                // ),
                // const Spacer(),
                // Column(
                //   crossAxisAlignment: CrossAxisAlignment.end,
                //   children: const [
                //     Text(
                //       'Product Purchase',
                //       style: TextStyle(fontWeight: FontWeight.w600),
                //     ),
                //     Text(
                //       'BD 42.500',
                //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                //     ),
                //   ],
                // ),
              ],
            ),
            const _ActionsRow(['Rate Order', 'Reorder']),
          ],
        ),
      ),
    );
  }
}

class _ServiceOrderCard extends StatelessWidget {
  const _ServiceOrderCard();

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _HeaderRow(
            title: 'Order ID: #ORD-45891',
            chipText: 'Scheduled',
            chipColor: Color(0xffFFF3CC),
            textColor: Color(0xffB78B00),
          ),
          const SizedBox(height: 4),
          Text(
            'Service Provider: CoolFix AC Services',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontFamily: FontFamily.poppins,
              fontSize: 11.sp,
            ),
          ),
          const SizedBox(height: 10),
          DottedDivider(),
          const SizedBox(height: 10),
          Row(
            children: [
              // ClipRRect(
              //   borderRadius: BorderRadius.circular(10),
              //   child: Image.asset(
              //     'assets/png/6658 1.png',
              //     width: 60,
              //     height: 60,
              //     fit: BoxFit.cover,
              //   ),
              // ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AC General Maintenance   (1 Unit)',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontFamily: FontFamily.poppins,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
              ),
              // Column(
              //   crossAxisAlignment: CrossAxisAlignment.end,
              //   children: const [
              //     Text(
              //       'Service Request',
              //       style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
              //     ),
              //     Text(
              //       'BD 42.200',
              //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              //     ),
              //   ],
              // ),
            ],
          ),
          const SizedBox(height: 16),
          const _ActionsRow(['Reschedule', 'Contact Provider']),
        ],
      ),
    );
  }
}

// class _EmptyState extends StatelessWidget {
//   const _EmptyState();

//   @override
//   Widget build(BuildContext context) {
//     return _Card(
//       child: Row(
//         children: [
//           Image.asset('assets/png/6658 1.png', width: 110),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Text(
//                   'No Orders Found',
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   'You haven’t placed any orders yet.\nStart browsing products or book a service to see your orders here.',
//                 ),
//                 const SizedBox(height: 12),
//                 ElevatedButton(
//                   onPressed: () {},
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Color(0xff5FAF8A),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(24),
//                     ),
//                   ),
//                   child: const Text('Browse Products'),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class _Card extends StatelessWidget {
  final Widget child;

  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.sp),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: Color(0xff5E7A7B).withValues(alpha: 0.2)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, offset: Offset(0, 0)),
        ],
      ),
      child: child,
    );
  }
}

class _HeaderRow extends StatelessWidget {
  final String title;
  final String chipText;
  final Color chipColor;
  final Color textColor;

  const _HeaderRow({
    required this.title,
    required this.chipText,
    this.chipColor = const Color(0xffEAF2EE),
    this.textColor = const Color(0xff245C4C),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 6.h),
          decoration: BoxDecoration(
            color: chipColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            chipText,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontFamily: FontFamily.poppins,
              fontSize: 12.sp,
            ),
          ),
        ),
      ],
    );
  }
}

class _ActionsRow extends StatelessWidget {
  final List<String> actions;

  const _ActionsRow(this.actions);

  IconData _iconForAction(String action) {
    switch (action) {
      case 'Rate order':
        return Icons.star_outline_rounded;
      case 'Invoice':
        return Icons.download_rounded;
      case 'Reorder':
        return Icons.refresh;
      case 'Reschedule':
        return Icons.schedule;
      case 'Contact Provider':
        return Icons.call_outlined;
      default:
        return Icons.star_outline_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: actions
          .map(
            (e) => Expanded(
              child: Container(
                height: 30.h,
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color(0xff5E7A7B).withValues(alpha: 0.2),
                  ),
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_iconForAction(e), size: 14.sp, color: Colors.black54),
                    const SizedBox(width: 6),
                    Text(
                      e,
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins,
                        fontSize: 10.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

// class _ItemRow extends StatelessWidget {
//   final String image;
//   final String text;

//   const _ItemRow(this.image, this.text);

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         ClipRRect(
//           borderRadius: BorderRadius.circular(8),
//           child: Image.asset(image, width: 36, height: 36, fit: BoxFit.cover),
//         ),
//         const SizedBox(width: 8),
//         Text(text),
//       ],
//     );
//   }
// }

// class _StatusChip extends StatelessWidget {
//   final String text;
//   final Color color;

//   const _StatusChip(this.text, this.color);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(.15),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(text, style: TextStyle(color: color)),
//     );
//   }
// }

// class _ServiceTag extends StatelessWidget {
//   const _ServiceTag();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//       decoration: BoxDecoration(
//         color: Color(0xffE6F4F1),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: const Text('Service Request'),
//     );
//   }
// }

class DottedDivider extends StatelessWidget {
  final double height;
  final Color color;
  final double dashWidth;
  final double dashSpace;

  DottedDivider({
    super.key,
    this.height = 1,
    Color? color,
    this.dashWidth = 6,
    this.dashSpace = 4,
  }) : color = color ?? Color(0xff5E7A7B).withValues(alpha: 0.2);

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
