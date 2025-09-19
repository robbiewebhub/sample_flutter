import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';
import 'package:voca_voca/core/theme/app_text_styles.dart';

class HoverTooltipButton extends StatefulWidget {
  final VoidCallback? onTap;
  final Widget child;
  final String tooltipMessage;
  final BorderRadius? borderRadius;

  const HoverTooltipButton({
    super.key,
    required this.onTap,
    required this.child,
    required this.tooltipMessage,
    this.borderRadius,
  });

  @override
  State<HoverTooltipButton> createState() => _HoverTooltipButtonState();
}

class _HoverTooltipButtonState extends State<HoverTooltipButton> {
  OverlayEntry? _overlayEntry;
  Timer? _hoverTimer;

  void _showOverlay(BuildContext context, PointerEnterEvent event) {
    _hoverTimer = Timer(const Duration(milliseconds: 0), () {
      final overlay = Overlay.of(context);
      final renderBox = context.findRenderObject() as RenderBox?;
      final offset = renderBox?.localToGlobal(Offset.zero) ?? Offset.zero;

      _overlayEntry = OverlayEntry(
        builder:
            (context) => Positioned(
              left: offset.dx + 40.widthMultiplier,
              top: offset.dy - 15.heightMultiplier,
              child: Material(
                color: AppColors.transperent,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary3,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    widget.tooltipMessage,
                    style: CustomTextStyle.size12W400().copyWith(
                      color: AppColors.white100,
                    ),
                  ),
                ),
              ),
            ),
      );

      overlay.insert(_overlayEntry!);
    });
  }

  void _removeOverlay([PointerExitEvent? _]) {
    _hoverTimer?.cancel();
    _hoverTimer = null;
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  @override
  void dispose() {
    _hoverTimer?.cancel();
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (e) => _showOverlay(context, e),
      onExit: _removeOverlay,
      child: InkWell(
        borderRadius: widget.borderRadius,
        splashColor: AppColors.transperent,
        highlightColor: AppColors.transperent,
        hoverColor: AppColors.transperent,
        onTap: widget.onTap,
        child: widget.child,
      ),
    );
  }
}
