import 'package:flutter/material.dart';
const _kTeal      = Color(0xFF3CAAAE);
const _kTerracota = Color(0xFFB47A64);
const _kSurface   = Color(0xFFF7F4F2);
const _kBorder    = Color(0xFFDDD5CF);
const _kLabel     = Color(0xFF7E9896);
const _kText      = Color(0xFF2C3E3F);

Future<Map<String, String>?> showAddAddressSheet(BuildContext context) {
  return showModalBottomSheet<Map<String, String>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const AddAddressSheet(),
  );
}

class _RipplePainter extends CustomPainter {
  final double pulse;
  _RipplePainter(this.pulse);

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    for (int i = 0; i < 3; i++) {
      final t = (pulse - i * 0.25).clamp(0.0, 1.0);
      if (t == 0) continue;
      final radius  = 24.0 + t * 28.0;
      final opacity = (1 - t) * 0.13;
      canvas.drawCircle(
        Offset(cx, cy),
        radius,
        Paint()
          ..color = _kTeal.withValues( alpha :opacity)
          ..style = PaintingStyle.fill,
      );
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) => old.pulse != pulse;
}

class _AnimatedHeader extends StatefulWidget {
  const _AnimatedHeader();
  @override
  State<_AnimatedHeader> createState() => _AnimatedHeaderState();
}

class _AnimatedHeaderState extends State<_AnimatedHeader>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _float;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();

    _float = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 0.0, end: -5.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween(begin: -5.0, end: 0.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 40,
      ),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 20),
    ]).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              painter: _RipplePainter(_ctrl.value),
              size: const Size(double.infinity, 90),
            ),
            Transform.translate(
              offset: Offset(0, _float.value),
              child: Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: _kTeal.withValues( alpha :0.10),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: _kTeal.withValues( alpha :0.18),
                    width: 1.5,
                  ),
                ),
                child: const Icon(
                  Icons.location_on_rounded,
                  color: _kTeal,
                  size: 28,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  final int filled;
  const _StepDots(this.filled);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(4, (i) {
        final active = i < filled;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: active ? _kTeal : _kBorder,
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}

class _AnimatedField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final Duration delay;
  final String? Function(String?)? validator;
  final TextInputType keyboardType;

  const _AnimatedField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.delay,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  State<_AnimatedField> createState() => _AnimatedFieldState();
}

class _AnimatedFieldState extends State<_AnimatedField>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double>   _opacity;
  late Animation<Offset>   _slide;

  bool    _focused   = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 480),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide   = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));

    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _runValidation() {
    if (widget.validator != null) {
      setState(() => _errorText = widget.validator!(widget.controller.text));
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasError = _errorText != null && _errorText!.isNotEmpty;

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _slide,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Focus(
              onFocusChange: (f) {
                setState(() => _focused = f);
                if (!f) _runValidation();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: hasError
                        ? _kTerracota
                        : _focused
                            ? _kTeal
                            : _kBorder,
                    width: (_focused || hasError) ? 1.6 : 1.0,
                  ),
                  boxShadow: hasError
                      ? [
                          BoxShadow(
                            color: _kTerracota.withValues( alpha :0.09),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : _focused
                          ? [
                              BoxShadow(
                                color: _kTeal.withValues( alpha :0.12),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [
                              BoxShadow(
                                color: Colors.black.withValues( alpha :0.04),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                ),
                child: TextFormField(
                  controller: widget.controller,
                  keyboardType: widget.keyboardType,
                  onChanged: (_) {
                    if (hasError) setState(() => _errorText = null);
                  },
                  style: const TextStyle(
                    fontSize: 14,
                    color: _kText,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    labelText: widget.label,
                    hintText: widget.hint,
                    hintStyle: TextStyle(
                      color: _kLabel.withValues( alpha :0.50),
                      fontSize: 13,
                    ),
                    labelStyle: TextStyle(
                      color: hasError
                          ? _kTerracota
                          : _focused
                              ? _kTeal
                              : _kLabel,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                    ),
                    floatingLabelStyle: TextStyle(
                      color: hasError
                          ? _kTerracota
                          : _focused
                              ? _kTeal
                              : _kLabel,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    prefixIcon: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.all(10),
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: hasError
                            ? _kTerracota.withValues( alpha :0.08)
                            : _focused
                                ? _kTeal.withValues( alpha :0.10)
                                : _kSurface,
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Icon(
                        widget.icon,
                        size: 18,
                        color: hasError
                            ? _kTerracota
                            : _focused
                                ? _kTeal
                                : _kLabel,
                      ),
                    ),
                    // Suppress Flutter's built-in inline error
                    errorStyle: const TextStyle(height: 0, fontSize: 0),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 14,
                    ),
                  ),
                  validator: (v) {
                    final err = widget.validator?.call(v);
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) setState(() => _errorText = err);
                    });
                    return err;
                  },
                ),
              ),
            ),

            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              child: hasError
                  ? Padding(
                      padding: const EdgeInsets.only(top: 5, left: 6),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.info_outline_rounded,
                            size: 12,
                            color: _kTerracota,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _errorText!,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: _kTerracota,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class AddAddressSheet extends StatefulWidget {
  const AddAddressSheet({super.key});

  @override
  State<AddAddressSheet> createState() => _AddAddressSheetState();
}

class _AddAddressSheetState extends State<AddAddressSheet>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  final blockCtrl    = TextEditingController();
  final roadCtrl     = TextEditingController();
  final buildingCtrl = TextEditingController();
  final flatCtrl     = TextEditingController();

  late AnimationController _sheetCtrl;
  late Animation<double>   _sheetOpacity;
  late Animation<Offset>   _sheetSlide;

  bool _saving      = false;
  int  _filledCount = 0;

  @override
  void initState() {
    super.initState();
    _sheetCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _sheetOpacity = CurvedAnimation(parent: _sheetCtrl, curve: Curves.easeOut);
    _sheetSlide   = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _sheetCtrl, curve: Curves.easeOutCubic),
    );
    _sheetCtrl.forward();

    for (final c in [blockCtrl, roadCtrl, buildingCtrl, flatCtrl]) {
      c.addListener(_updateFilled);
    }
  }

  void _updateFilled() {
    setState(() {
      _filledCount = [blockCtrl, roadCtrl, buildingCtrl, flatCtrl]
          .where((c) => c.text.trim().isNotEmpty)
          .length;
    });
  }

  @override
  void dispose() {
    _sheetCtrl.dispose();
    for (final c in [blockCtrl, roadCtrl, buildingCtrl, flatCtrl]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    await Future.delayed(const Duration(milliseconds: 650));
    if (!mounted) return;
    Navigator.pop(context, {
      'block':    blockCtrl.text.trim(),
      'road':     roadCtrl.text.trim(),
      'building': buildingCtrl.text.trim(),
      'flat':     flatCtrl.text.trim(),
    });
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return FadeTransition(
      opacity: _sheetOpacity,
      child: SlideTransition(
        position: _sheetSlide,
        child: Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          padding: EdgeInsets.fromLTRB(0, 0, 0, bottomInset),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: _kBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              const _AnimatedHeader(),

              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Add New Address',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: _kText,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Fill in your delivery details',
                            style: TextStyle(
                              fontSize: 12,
                              color: _kLabel.withValues( alpha :0.8),
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _StepDots(_filledCount),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      _AnimatedField(
                        controller: blockCtrl,
                        label: 'Block',
                        hint: 'e.g. 318',
                        icon: Icons.grid_view_rounded,
                        delay: const Duration(milliseconds: 80),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Block is required' : null,
                      ),
                      const SizedBox(height: 10),
                      _AnimatedField(
                        controller: roadCtrl,
                        label: 'Road',
                        hint: 'e.g. Road 12',
                        icon: Icons.turn_slight_right_rounded,
                        delay: const Duration(milliseconds: 160),
                        validator: (v) =>
                            v == null || v.isEmpty ? 'Road is required' : null,
                      ),
                      const SizedBox(height: 10),
                      _AnimatedField(
                        controller: buildingCtrl,
                        label: 'Building / House',
                        hint: 'e.g. Al Noor Building',
                        icon: Icons.apartment_rounded,
                        delay: const Duration(milliseconds: 240),
                        validator: (v) => v == null || v.isEmpty
                            ? 'Building is required'
                            : null,
                      ),
                      const SizedBox(height: 10),
                      _AnimatedField(
                        controller: flatCtrl,
                        label: 'Flat / Unit  (optional)',
                        hint: 'e.g. Flat 4A',
                        icon: Icons.door_front_door_outlined,
                        delay: const Duration(milliseconds: 320),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              Divider(height: 1, color: _kBorder.withValues( alpha :0.5)),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                child: Row(
                  children: [

                    Expanded(
                      child: GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(color: _kBorder),
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: _kLabel,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onTap: _saving ? null : _save,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          height: 50,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF3CAAAE), Color(0xFF2A8F93)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(13),
                            boxShadow: [
                              BoxShadow(
                                color: _kTeal.withValues( alpha :0.32),
                                blurRadius: 14,
                                offset: const Offset(0, 5),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 250),
                            child: _saving
                                ? const SizedBox(
                                    key: ValueKey('loader'),
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Colors.white,
                                    ),
                                  )
                                : const Row(
                                    key: ValueKey('label'),
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on_rounded,
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                      SizedBox(width: 6),
                                      Text(
                                        'Save Address',
                                        style: TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.white,
                                          letterSpacing: 0.1,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}