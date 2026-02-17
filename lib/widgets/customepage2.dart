import 'dart:async';
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/widgets/profileshimmer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailsScaffold extends StatefulWidget {
  final String title;
  final Widget body;
  final Widget? bottomSheet;
  final List<String> images;
  final bool showCarousel;
  final bool showBackButton;
  final VoidCallback? onBack;
  final String headerImage;
  final Widget? topRightAction;

  const ProductDetailsScaffold({
    super.key,
    required this.title,
    required this.body,
    required this.headerImage,
    required this.images,
    this.bottomSheet,
    this.showCarousel = true,
    this.showBackButton = true,
    this.onBack,
    this.topRightAction,
  });

  @override
  State<ProductDetailsScaffold> createState() => _ProductDetailsScaffoldState();
}

class _ProductDetailsScaffoldState extends State<ProductDetailsScaffold> {
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    if (widget.images.length > 1) {
      _timer = Timer.periodic(const Duration(seconds: 3), (_) {
        if (!mounted) return;
        setState(() {
          _index = (_index + 1) % widget.images.length;
        });
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Widget _buildImage(String? path) {
    // If path is null or empty, show shimmer
    if (path == null || path.isEmpty) {
      return const AppShimmer(width: double.infinity, height: 155);
    }

    final isNetwork = path.startsWith('http');

    // For local assets, show them directly
    if (!isNetwork) {
      return Image.asset(path, fit: BoxFit.cover, width: double.infinity);
    }

    // For network images: Shimmer -> Image on success -> Fallback image on error
    return CachedNetworkImage(
      imageUrl: path,
      fit: BoxFit.fitWidth,
      width: double.infinity,
      fadeInDuration: const Duration(milliseconds: 500),
      fadeOutDuration: const Duration(milliseconds: 500),

      // Show shimmer while loading
      placeholder: (_, __) =>
          const AppShimmer(width: double.infinity, height: 155),

      // Show fallback image only on error
      errorWidget: (_, __, ___) => Image.asset(
        'assets/png/restaurant (2).png',
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets;
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;

    final isSmallPhone = screenWidth < 360;
    final isMediumPhone1 = screenWidth >= 360 && screenWidth < 400;
    final isMediumPhone2 = screenWidth >= 400 && screenWidth < 420;
    final isLargePhone = screenWidth >= 420 && screenWidth < 460;
    final isExtraLargePhone = screenWidth >= 460 && screenWidth < 600;

    double whiteTop;

    if (isSmallPhone) {
      whiteTop = 120;
    } else if (isMediumPhone1) {
      whiteTop = 100.h;
    } else if (isMediumPhone2) {
      whiteTop = 75;
    } else if (isLargePhone) {
      whiteTop = 100;
    } else if (isExtraLargePhone) {
      whiteTop = 95;
    } else {
      whiteTop = 100;
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F7),
      body: Stack(
        children: [
          SizedBox(
            height: 220.h,
            width: double.infinity,
            child: Image.asset(widget.headerImage, fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Stack(
                children: [
                  if (widget.showBackButton)
                    Align(
                      alignment: Alignment.topLeft,
                      child: GestureDetector(
                        onTap: widget.onBack ?? () => Navigator.pop(context),
                        child: const CircleAvatar(
                          backgroundColor: Color(0xffF2F3EA),
                          child: Icon(Icons.arrow_back),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: const Color(0xFFB9E97A),
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w600,
                        fontFamily: FontFamily.poppins,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            top: whiteTop,
            left: 15.w,
            right: 15.w,
            bottom: widget.bottomSheet != null ? 0 : 12,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
              ),
              child: Column(
                children: [
                  if (widget.showCarousel)
                    SizedBox(
                      height: 155,
                      child: Stack(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 500),
                            child: ClipRRect(
                              key: ValueKey(
                                widget.images.isNotEmpty
                                    ? widget.images[_index]
                                    : "empty",
                              ),
                              borderRadius: BorderRadius.circular(20),
                              child: _buildImage(
                                widget.images.isNotEmpty
                                    ? widget.images[_index]
                                    : null,
                              ),
                            ),
                          ),
                          if (widget.topRightAction != null)
                            Positioned(
                              top: 12,
                              right: 28,
                              child: widget.topRightAction!,
                            ),
                        ],
                      ),
                    ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.fromLTRB(
                        16,
                        widget.showCarousel ? 20 : 12,
                        16,
                        widget.bottomSheet != null ? 120 : 24,
                      ),
                      child: widget.body,
                    ),
                  ),
                ],
              ),
            ),
          ),

          if (widget.bottomSheet != null)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.fromLTRB(
                  16.w,
                  12.h,
                  16.w,
                  bottomInset.bottom + 12.h,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(20.r),
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: widget.bottomSheet,
              ),
            ),
        ],
      ),
    );
  }
}
