import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FingerprintButton extends StatefulWidget {
  const FingerprintButton({
    super.key,
    required this.onTap,
    required this.isLoading,
  });

  final VoidCallback onTap;
  final bool isLoading;

  @override
  State<FingerprintButton> createState() => _FingerprintButtonState();
}

class _FingerprintButtonState extends State<FingerprintButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _scaleAnimation = Tween<double>(
      begin: 0.96,
      end: 1.05,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(covariant FingerprintButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isLoading && oldWidget.isLoading) {
      _controller
        ..stop()
        ..animateBack(0);
    }
  }

  Future<void> _handleTap() async {
    if (widget.isLoading) {
      return;
    }
    await _controller.forward(from: 0);
    if (!mounted) {
      return;
    }
    widget.onTap();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(160),
      onTap: _handleTap,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          final scale = widget.isLoading ? _scaleAnimation.value : 1.0;
          return Transform.scale(scale: scale, child: child);
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: widget.isLoading ? 300 : 280,
              height: widget.isLoading ? 300 : 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
                border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: widget.isLoading ? 236 : 220,
              height: widget.isLoading ? 236 : 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(
                  colors: [Color(0xFF5D7CFF), Color(0xFF71E0FF)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blueAccent.withValues(
                      alpha: widget.isLoading ? 0.34 : 0.24,
                    ),
                    blurRadius: widget.isLoading ? 36 : 28,
                    spreadRadius: widget.isLoading ? 6 : 2,
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: widget.isLoading ? 172 : 160,
              height: widget.isLoading ? 172 : 160,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Center(
                child: widget.isLoading
                    ? const CircularProgressIndicator(
                        color: AppColors.primaryBlue,
                      )
                    : const Icon(
                        Icons.touch_app_rounded,
                        size: 88,
                        color: AppColors.muted,
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
