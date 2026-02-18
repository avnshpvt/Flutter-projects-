import 'dart:ui';
import 'package:get/get.dart';

enum CheckoutStage {
  idle,
  verifyingStock,
  processingPayment,
  finalizingOrder,
  completed,
}

class CheckoutProgressController extends GetxController {
  final progress = 0.0.obs;
  final isCompleted = false.obs;
  final isProcessing = false.obs;
  final shimmerOffset = 0.0.obs;
  final pulseScale = 1.0.obs;

  final stage = CheckoutStage.idle.obs;

  // Drive shimmer sweep continuously while processing
  bool _shimmerRunning = false;

  String get statusText {
    switch (stage.value) {
      case CheckoutStage.verifyingStock:
        return 'Verifying stock…';
      case CheckoutStage.processingPayment:
        return 'Processing payment…';
      case CheckoutStage.finalizingOrder:
        return 'Finalising order…';
      case CheckoutStage.completed:
        return 'Order placed!';
      default:
        return 'CHECK OUT  28.000 BD';
    }
  }

  String get stageSubtext {
    switch (stage.value) {
      case CheckoutStage.verifyingStock:
        return 'Checking item availability';
      case CheckoutStage.processingPayment:
        return 'Securing your transaction';
      case CheckoutStage.finalizingOrder:
        return 'Confirming with the supplier';
      case CheckoutStage.completed:
        return 'Thank you for your order';
      default:
        return '';
    }
  }

  Future<void> startFakeCheckout(VoidCallback onFinished) async {
    if (isProcessing.value) return;

    isProcessing.value = true;
    isCompleted.value = false;
    progress.value = 0.0;
    _startShimmer();
    _startPulse();

    // ── 0 → 30 % Verifying stock ─────────────────────────────────────────
    stage.value = CheckoutStage.verifyingStock;
    await _animateTo(0.30, stepMs: 60, easeOut: false);

    // slight pause — feels "real"
    await Future.delayed(const Duration(milliseconds: 300));

    // ── 30 → 58 % Processing payment ─────────────────────────────────────
    stage.value = CheckoutStage.processingPayment;
    await _animateTo(0.58, stepMs: 70, easeOut: false);

    await Future.delayed(const Duration(milliseconds: 400));

    // ── 58 → 82 % Finalising ─────────────────────────────────────────────
    stage.value = CheckoutStage.finalizingOrder;
    await _animateTo(0.82, stepMs: 55, easeOut: false);

    // hold — API latency simulation
    await Future.delayed(const Duration(milliseconds: 800));

    // ── 82 → 100 % Fast completion with ease-out feel ────────────────────
    await _animateTo(1.0, stepMs: 14, easeOut: true);

    _shimmerRunning = false;
    stage.value = CheckoutStage.completed;
    isCompleted.value = true;

    await Future.delayed(const Duration(milliseconds: 1400));
    onFinished();
  }

  /// Smoothly animate [progress] to [target].
  /// [easeOut] applies a sqrt curve so it decelerates nicely near the end.
  Future<void> _animateTo(
    double target, {
    required int stepMs,
    bool easeOut = false,
  }) async {
    final start = progress.value;
    final steps = ((target - start) * 100).round().abs();
    for (int i = 0; i <= steps; i++) {
      final t = steps == 0 ? 1.0 : i / steps;
      final easedT = easeOut ? _easeOutCubic(t) : t;
      progress.value = lerpDouble(start, target, easedT)!;
      await Future.delayed(Duration(milliseconds: stepMs));
    }
  }

  double _easeOutCubic(double t) => 1 - (1 - t) * (1 - t) * (1 - t);

  void _startShimmer() async {
    _shimmerRunning = true;
    while (_shimmerRunning) {
      // sweep from -0.3 to 1.3 continuously
      shimmerOffset.value = -0.3;
      for (double x = -0.3; x <= 1.3; x += 0.012) {
        if (!_shimmerRunning) break;
        shimmerOffset.value = x;
        await Future.delayed(const Duration(milliseconds: 14));
      }
      await Future.delayed(const Duration(milliseconds: 600));
    }
  }

  void _startPulse() async {
    while (isProcessing.value && !isCompleted.value) {
      pulseScale.value = 1.04;
      await Future.delayed(const Duration(milliseconds: 700));
      pulseScale.value = 1.0;
      await Future.delayed(const Duration(milliseconds: 700));
    }
    pulseScale.value = 1.0;
  }

  void reset() {
    _shimmerRunning = false;
    progress.value = 0.0;
    isCompleted.value = false;
    isProcessing.value = false;
    stage.value = CheckoutStage.idle;
    shimmerOffset.value = 0.0;
    pulseScale.value = 1.0;
  }
}
