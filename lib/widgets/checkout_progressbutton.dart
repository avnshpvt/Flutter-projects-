import 'dart:math' as math;

import 'package:b2b_souq/controllers/checkout_progress_controller.dart';
import 'package:b2b_souq/gen/fonts.gen.dart';
import 'package:b2b_souq/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Colours matching your app palette
// ─────────────────────────────────────────────────────────────────────────────
const _kBrand = Color(0xFFB47A64); // terracotta — idle / processing fill
const _kSuccess = Color(0xFF3CAAAE); // teal        — completed fill
const _kTrack = Color(0xFFCF9B8A); // light terracotta — progress track bg
const _kWhite = Colors.white;

// ─────────────────────────────────────────────────────────────────────────────
// Shimmer painter — a soft bright band sweeping L→R over the button
// ─────────────────────────────────────────────────────────────────────────────
class _ShimmerPainter extends CustomPainter {
  final double offset; // 0.0–1.0 position of shimmer centre
  final double radius;
  _ShimmerPainter(this.offset, this.radius);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width * offset;
    final gradient =
        LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            Colors.white.withValues(alpha: 0.0),
            Colors.white.withValues(alpha: 0.18),
            Colors.white.withValues(alpha: 0.30),
            Colors.white.withValues(alpha: 0.18),
            Colors.white.withValues(alpha: 0.0),
            Colors.transparent,
          ],
          stops: const [0, 0.35, 0.45, 0.50, 0.55, 0.65, 1],
        ).createShader(
          Rect.fromCenter(
            center: Offset(cx, size.height / 2),
            width: size.width * 0.55,
            height: size.height,
          ),
        );

    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(radius),
    );
    canvas.clipRRect(rrect);
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(cx, size.height / 2),
        width: size.width * 0.55,
        height: size.height,
      ),
      Paint()..shader = gradient,
    );
  }

  @override
  bool shouldRepaint(_ShimmerPainter old) => old.offset != offset;
}

// ─────────────────────────────────────────────────────────────────────────────
// Animated bouncing dots indicator (3 dots, phase-shifted)
// ─────────────────────────────────────────────────────────────────────────────
class _BouncingDots extends StatefulWidget {
  final Color color;
  const _BouncingDots({this.color = _kWhite});

  @override
  State<_BouncingDots> createState() => _BouncingDotsState();
}

class _BouncingDotsState extends State<_BouncingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final phase = (i / 3.0);
            final t = (_ctrl.value - phase + 1.0) % 1.0;
            final y = math.sin(t * math.pi) * 4.0;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 1.5),
              child: Transform.translate(
                offset: Offset(0, -y),
                child: Container(
                  width: 4,
                  height: 4,
                  decoration: BoxDecoration(
                    color: widget.color.withValues(alpha: 0.85),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Stage pill — tiny label above the button showing current step
// ─────────────────────────────────────────────────────────────────────────────
class _StagePill extends StatelessWidget {
  final String text;
  const _StagePill(this.text);

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.4),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim, curve: Curves.ease)),
          child: child,
        ),
      ),
      child: text.isEmpty
          ? const SizedBox.shrink()
          : Container(
              key: ValueKey(text),
              margin: EdgeInsets.only(bottom: 6.h),
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.h),
              decoration: BoxDecoration(
                color: _kBrand.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(color: _kBrand.withValues(alpha: 0.25)),
              ),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 9.5.sp,
                  color: _kBrand,
                  fontWeight: FontWeight.w500,
                  fontFamily: FontFamily.poppins,
                  letterSpacing: 0.3,
                ),
              ),
            ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Success tick with scale-bounce
// ─────────────────────────────────────────────────────────────────────────────
class _SuccessTick extends StatefulWidget {
  const _SuccessTick({required ValueKey<String> key});
  @override
  State<_SuccessTick> createState() => _SuccessTickState();
}

class _SuccessTickState extends State<_SuccessTick>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: 1.3), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 0.9), weight: 20),
      TweenSequenceItem(tween: Tween(begin: 0.9, end: 1.0), weight: 20),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scale,
      builder: (_, __) => Transform.scale(
        scale: _scale.value,
        child: Container(
          width: 22,
          height: 22,
          decoration: const BoxDecoration(
            color: Colors.white24,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.check_rounded, color: _kWhite, size: 14),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// THE MAIN BUTTON
// ─────────────────────────────────────────────────────────────────────────────
class CheckoutProgressButton extends StatelessWidget {
  CheckoutProgressButton({super.key});

  final controller = Get.put(CheckoutProgressController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final prog = controller.progress.value;
      final finished = controller.isCompleted.value;
      final processing = controller.isProcessing.value;
      final shimmer = controller.shimmerOffset.value;
      final subtext = controller.stageSubtext;
      final btnColor = finished ? _kSuccess : _kBrand;

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Stage sub-label (slides in above button) ──────────────────
          if (processing) _StagePill(subtext),

          // ── Button ────────────────────────────────────────────────────
          GestureDetector(
            onTap: processing
                ? null
                : () => controller.startFakeCheckout(() {
                    context.pushNamed(ordersuccessfulRoute);
                  }),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeInOut,
              height: 52.h,
              width: double.infinity,
              decoration: BoxDecoration(
                color: btnColor,
                borderRadius: BorderRadius.circular(12.r),
                boxShadow: [
                  BoxShadow(
                    color: btnColor.withValues(alpha: finished ? 0.45 : 0.30),
                    blurRadius: finished ? 20 : 12,
                    offset: const Offset(0, 5),
                    spreadRadius: finished ? 1 : 0,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Stack(
                  children: [
                    // ── Track (unfilled portion) ───────────────────────
                    if (processing && !finished)
                      Positioned.fill(
                        child: Container(
                          color: _kTrack.withValues(alpha: 0.35),
                        ),
                      ),

                    // ── Filled progress bar ────────────────────────────
                    if (processing)
                      AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 80),
                        widthFactor: prog.clamp(0.0, 1.0),
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            color: finished ? _kSuccess : _kBrand,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                        ),
                      ),

                    // ── Dark overlay tint on filled section ───────────
                    if (processing && !finished)
                      AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 80),
                        widthFactor: prog.clamp(0.0, 1.0),
                        alignment: Alignment.centerLeft,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12.r),
                              bottomLeft: Radius.circular(12.r),
                              topRight: prog >= 0.98
                                  ? Radius.circular(12.r)
                                  : Radius.circular(12.r),
                              bottomRight: prog >= 0.98
                                  ? Radius.circular(12.r)
                                  : Radius.circular(12.r),
                            ),
                          ),
                        ),
                      ),

                    // ── Shimmer sweep ──────────────────────────────────
                    if (processing && !finished)
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _ShimmerPainter(shimmer, 12.r),
                        ),
                      ),

                    // ── Content row ────────────────────────────────────
                    Positioned.fill(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 22.w),
                        child: Row(
                          children: [
                            // Label
                            Expanded(
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 350),
                                transitionBuilder: (child, anim) =>
                                    FadeTransition(
                                      opacity: anim,
                                      child: SlideTransition(
                                        position:
                                            Tween<Offset>(
                                              begin: const Offset(-0.08, 0),
                                              end: Offset.zero,
                                            ).animate(
                                              CurvedAnimation(
                                                parent: anim,
                                                curve: Curves.ease,
                                              ),
                                            ),
                                        child: child,
                                      ),
                                    ),
                                child: Text(
                                  controller.statusText,
                                  key: ValueKey(controller.stage.value),
                                  style: TextStyle(
                                    color: _kWhite,
                                    fontWeight: FontWeight.w600,
                                    fontFamily: FontFamily.poppins,
                                    fontSize: 13.sp,
                                    letterSpacing: 0.2,
                                  ),
                                ),
                              ),
                            ),

                            // Right icon / indicator
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 350),
                              child: finished
                                  ? const _SuccessTick(key: ValueKey('done'))
                                  : processing
                                  ? SizedBox(
                                      key: const ValueKey('dots'),
                                      height: 20,
                                      child: _BouncingDots(
                                        color: _kWhite.withValues(alpha: 0.9),
                                      ),
                                    )
                                  : Icon(
                                      Icons.arrow_forward_rounded,
                                      key: const ValueKey('arrow'),
                                      color: _kWhite.withValues(alpha: 0.85),
                                      size: 18.sp,
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Percentage caption ─────────────────────────────────────────
          if (processing && !finished)
            Padding(
              padding: EdgeInsets.only(top: 6.h, right: 3.w),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(prog * 100).toInt()}%',
                    key: ValueKey((prog * 100).toInt()),
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: _kBrand.withValues(alpha: 0.6),
                      fontWeight: FontWeight.w500,
                      fontFamily: FontFamily.poppins,
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }
}
