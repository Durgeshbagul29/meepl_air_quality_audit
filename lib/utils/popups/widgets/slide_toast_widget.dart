import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/popups/widgets/toast_content_widget.dart';

/// Floating iOS-style toast overlay widget that expands horizontally from the
/// top center and contracts back before dismissal.
class SlideToastWidget extends StatefulWidget {
  const SlideToastWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    required this.backgroundColor,
    required this.duration,
    required this.onDismissed,
  });

  final Widget icon;
  final String title;
  final String message;
  final Color backgroundColor;
  final Duration duration;
  final VoidCallback onDismissed;

  @override
  State<SlideToastWidget> createState() => _SlideToastWidgetState();
}

class _SlideToastWidgetState extends State<SlideToastWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _widthAnimation;
  late Animation<double> _contentFadeAnimation;
  late Animation<Offset> _contentSlideAnimation;
  Timer? _timer;
  bool _isDismissing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Durations.long3,
      reverseDuration: Durations.medium3,
    );

    const smoothCurve = Cubic(0.16, 1.0, 0.3, 1.0);
    const reverseCurve = Cubic(0.4, 0.0, 1.0, 1.0);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, -0.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: smoothCurve),
        reverseCurve: const Interval(0.0, 0.65, curve: reverseCurve),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.82, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.55, curve: Curves.easeOutBack),
        reverseCurve: const Interval(0.0, 0.7, curve: reverseCurve),
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
        reverseCurve: const Interval(0.0, 0.35, curve: Curves.easeIn),
      ),
    );

    _widthAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.1, 0.78, curve: smoothCurve),
        reverseCurve: const Interval(0.15, 0.85, curve: Curves.easeInOutCubic),
      ),
    );

    _contentFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.42, 0.95, curve: Curves.easeOutCubic),
        reverseCurve: const Interval(0.55, 1.0, curve: Curves.easeIn),
      ),
    );

    _contentSlideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 0.16),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.42, 1.0, curve: smoothCurve),
        reverseCurve: const Interval(0.55, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
    _timer = Timer(widget.duration, _dismiss);
  }

  void _dismiss() {
    if (!mounted || _isDismissing) return;
    _isDismissing = true;
    _timer?.cancel();
    _timer = null;
    _controller.reverse().then((_) {
      if (mounted) widget.onDismissed();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timer = null;
    _controller.dispose();
    super.dispose();
  }

  double _measureTextWidth(
    String text,
    TextStyle style,
    TextDirection textDirection,
    TextScaler textScaler,
  ) {
    if (text.isEmpty) return 0;
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: textDirection,
      textScaler: textScaler,
      maxLines: 1,
    )..layout();
    return painter.width.ceilToDouble();
  }

  double _computeTargetWidth({
    required BuildContext context,
    required double maxAvailableWidth,
    required bool hasIcon,
    required TextStyle titleStyle,
    required TextStyle messageStyle,
  }) {
    final maxCardWidth = math.min(maxAvailableWidth, AppSizes.imgXXl * 2);
    final minExpandedWidth = math.min(
      AppSizes.imgLg + AppSizes.defaultSpace,
      maxCardWidth,
    );
    final textDirection = Directionality.of(context);
    final textScaler = MediaQuery.textScalerOf(context);

    final titleWidth =
        _measureTextWidth(widget.title, titleStyle, textDirection, textScaler);
    final messageWidth = _measureTextWidth(
      widget.message,
      messageStyle,
      textDirection,
      textScaler,
    );

    const horizontalPadding = AppSizes.md * 2;
    const iconSlotWidth = AppSizes.iconMd + AppSizes.buttonRadius;
    final contentWidth = horizontalPadding +
        (hasIcon ? iconSlotWidth : 0.0) +
        math.max(titleWidth, messageWidth) +
        AppSizes.xs;

    return contentWidth.clamp(minExpandedWidth, maxCardWidth);
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final topPadding = mediaQuery.padding.top;
    final bottomInset = mediaQuery.viewInsets.bottom;
    final availableBottom = bottomInset > 0
        ? bottomInset + AppSizes.sm
        : mediaQuery.padding.bottom + AppSizes.sm;
    final maxTop = math.max(
      AppSizes.sm,
      mediaQuery.size.height - availableBottom - AppSizes.imgMd,
    );
    final topOffset = math.min(topPadding + AppSizes.md, maxTop);

    final hasIcon = widget.icon is! SizedBox;
    final defaultFontFamily = DefaultTextStyle.of(context).style.fontFamily;
    final titleStyle = TextStyle(
      fontFamily: defaultFontFamily,
      color: AppColors.white,
      fontWeight: FontWeight.w600,
      fontSize: AppSizes.fontSizeSm,
      height: 1.25,
      letterSpacing: -0.1,
    );
    final messageStyle = TextStyle(
      fontFamily: defaultFontFamily,
      color: AppColors.tint(AppColors.white, 0.92),
      fontWeight: FontWeight.w400,
      fontSize: AppSizes.fontSizeXs,
      height: 1.3,
    );

    return AnimatedPositioned(
      duration: Durations.short4,
      curve: Curves.easeOutCubic,
      top: topOffset,
      bottom: availableBottom,
      left: AppSizes.md,
      right: AppSizes.md,
      child: Align(
        alignment: Alignment.topCenter,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final targetWidth = _computeTargetWidth(
              context: context,
              maxAvailableWidth: constraints.maxWidth,
              hasIcon: hasIcon,
              titleStyle: titleStyle,
              messageStyle: messageStyle,
            );
            final compactWidth = math.min(AppSizes.imgSm, targetWidth);
            const compactRadius = AppSizes.lg;
            final expandedRadius = widget.message.isNotEmpty
                ? AppSizes.cardRadiusLg + AppSizes.xs
                : AppSizes.lg;

            return SlideTransition(
              position: _slideAnimation,
              child: ScaleTransition(
                alignment: Alignment.topCenter,
                scale: _scaleAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: GestureDetector(
                    onVerticalDragEnd: (details) {
                      if (details.primaryVelocity != null &&
                          details.primaryVelocity! > 100) {
                        _dismiss();
                      }
                    },
                    onTap: _dismiss,
                    child: Material(
                      color: Colors.transparent,
                      child: AnimatedBuilder(
                        animation: _widthAnimation,
                        builder: (context, child) {
                          final widthProgress =
                              _widthAnimation.value.clamp(0.0, 1.0);
                          final currentWidth = lerpDouble(
                            compactWidth,
                            targetWidth,
                            widthProgress,
                          )!;
                          final currentRadius = lerpDouble(
                            compactRadius,
                            expandedRadius,
                            widthProgress,
                          )!;

                          return Container(
                            width: currentWidth,
                            constraints: BoxConstraints(
                              maxHeight: constraints.maxHeight,
                            ),
                            decoration: BoxDecoration(
                              color: widget.backgroundColor,
                              borderRadius:
                                  BorderRadius.circular(currentRadius),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.tint(AppColors.black, 0.14),
                                  blurRadius: AppSizes.lg,
                                  spreadRadius: 0,
                                  offset: const Offset(0, AppSizes.sm),
                                ),
                                BoxShadow(
                                  color: AppColors.tint(AppColors.black, 0.08),
                                  blurRadius: AppSizes.cardRadiusXs,
                                  spreadRadius: 0,
                                  offset: const Offset(
                                    0,
                                    AppSizes.cardElevation,
                                  ),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(currentRadius),
                              child: UnconstrainedBox(
                                constrainedAxis: Axis.vertical,
                                alignment: Alignment.center,
                                clipBehavior: Clip.hardEdge,
                                child: SizedBox(
                                  width: targetWidth,
                                  child: child,
                                ),
                              ),
                            ),
                          );
                        },
                        child: FadeTransition(
                          opacity: _contentFadeAnimation,
                          child: SlideTransition(
                            position: _contentSlideAnimation,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSizes.md,
                                vertical: AppSizes.buttonRadius,
                              ),
                              child: ToastContentWidget(
                                icon: widget.icon,
                                title: widget.title,
                                message: widget.message,
                                titleStyle: titleStyle,
                                messageStyle: messageStyle,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
