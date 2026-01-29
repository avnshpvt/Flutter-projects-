import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RotatingCategorySelector extends StatefulWidget {
  final ValueChanged<int>? onCategoryTap;

  const RotatingCategorySelector({super.key, this.onCategoryTap});

  @override
  State<RotatingCategorySelector> createState() =>
      _RotatingCategorySelectorState();
}

class _RotatingCategorySelectorState extends State<RotatingCategorySelector> {
  static const int _initialIndex = 2;
  static const int _virtualItemCount = 10000;

  late final PageController _controller;
  late final int _initialPage;
  double _currentPage = 0;

  final List<_CategoryData> items = const [
    _CategoryData("assets/svg/meat.svg", 'Meat'),
    _CategoryData("assets/svg/fish.svg", 'Fish'),
    _CategoryData("assets/svg/veg.svg", 'Vegetables'),
    _CategoryData("assets/svg/spices.svg", 'Spices'),
    _CategoryData("assets/svg/service.svg", 'Services'),
  ];

  @override
  void initState() {
    super.initState();

    _initialPage = (_virtualItemCount ~/ 2) + _initialIndex;

    _controller = PageController(
      viewportFraction: 0.22,
      initialPage: _initialPage,
    );

    _currentPage = _initialPage.toDouble();

    _controller.addListener(() {
      setState(() {
        _currentPage = _controller.page ?? _currentPage;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Positioned(
            bottom: -40,
            left: 0,
            right: 0,
            child: CustomPaint(
              size: const Size(double.infinity, 120),
              painter: ArcPainter(),
            ),
          ),
          PageView.builder(
            controller: _controller,
            itemCount: _virtualItemCount,
            physics: const BouncingScrollPhysics(),
            clipBehavior: Clip.none,
            itemBuilder: (context, index) {
              final realIndex = index % items.length;

              final diff = _currentPage - index;
              final absDiff = diff.abs();

              final scale = 1.1 - (absDiff * 0.11).clamp(0.0, 0.3);
              final rotation = diff * 0.35;
              final verticalOffset = -absDiff * 19;
              final isSelected = absDiff < 0.5;

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () {
                    _controller.animateToPage(
                      index,
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOutCubic,
                    );
                    widget.onCategoryTap?.call(realIndex);
                  },
                  child: Transform.translate(
                    offset: Offset(0, verticalOffset),
                    child: Transform.rotate(
                      angle: rotation,
                      child: Transform.scale(
                        scale: scale,
                        child: Transform.rotate(
                          angle: -rotation,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                padding: EdgeInsets.all(14.sp),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFF8D58C),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF003032)
                                        : const Color(0xFFBA8674),
                                    width: 1.5,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: Colors.black.withValues(
                                              alpha: 0.15,
                                            ),
                                            blurRadius: 12,
                                            offset: const Offset(0, 6),
                                          ),
                                        ]
                                      : [],
                                ),
                                child: SvgPicture.asset(
                                  items[realIndex].svgPath,
                                  width: 28.w,
                                  height: 28.h,
                                  colorFilter: const ColorFilter.mode(
                                    Color(0xFF003032),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                items[realIndex].label,
                                style: TextStyle(
                                  fontFamily: FontFamily.poppins,
                                  fontSize: 12.sp,
                                  fontWeight: isSelected
                                      ? FontWeight.w600
                                      : FontWeight.w500,
                                  color: const Color(0xFF003032),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategoryData {
  final String svgPath;
  final String label;

  const _CategoryData(this.svgPath, this.label);
}

class ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();
    path.moveTo(0, size.height);
    path.quadraticBezierTo(size.width / 2, -15, size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
