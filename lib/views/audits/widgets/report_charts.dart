import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';
import 'package:meepl_air_quality_audit/utils/theme/app_text_styles.dart';

/// Data item for [ReportDonutChart] and [ReportHorizontalBars].
class ChartSlice {
  const ChartSlice({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final double value;
  final Color color;
}

/// Data item for [ReportBarChart] (supports 1 or 2 grouped bars per category).
class BarGroupData {
  const BarGroupData({
    required this.label,
    required this.primaryValue,
    this.secondaryValue,
  });

  final String label;
  final double primaryValue;
  final double? secondaryValue;
}

/// Donut / Pie chart that animates smoothly from 0 to full sweep on mount.
class ReportDonutChart extends StatelessWidget {
  const ReportDonutChart({
    super.key,
    required this.slices,
    required this.centerValue,
    required this.centerLabel,
  });

  final List<ChartSlice> slices;
  final String centerValue;
  final String centerLabel;

  @override
  Widget build(BuildContext context) {
    final total = slices.fold<double>(0, (sum, s) => sum + s.value);
    if (total <= 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.lg),
        child: Center(
          child: Text('No data available for chart', style: AppTextStyles.caption),
        ),
      );
    }

    final numericCenter = int.tryParse(centerValue);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 850),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        final animatedCenter = numericCenter != null
            ? '${(numericCenter * t).round()}'
            : centerValue;

        return LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 420;
            final chart = SizedBox(
              width: 164,
              height: 164,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(164, 164),
                    painter: _DonutPainter(
                      slices: slices,
                      total: total,
                      progress: t,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        animatedCenter,
                        style: TextStyle(
                          fontSize: AppSizes.fontSizeXXl,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        centerLabel,
                        style: const TextStyle(
                          fontSize: AppSizes.fontSizeCaptionSm,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );

            final legend = Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final s in slices)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSizes.sm),
                    child: Row(
                      children: [
                        Container(
                          width: AppSizes.iconXxs,
                          height: AppSizes.iconXxs,
                          decoration: BoxDecoration(
                            color: s.color,
                            borderRadius: BorderRadius.circular(AppSizes.xxs),
                          ),
                        ),
                        const SizedBox(width: AppSizes.sm),
                        Expanded(
                          child: Text(
                            s.label,
                            style: const TextStyle(
                              fontSize: AppSizes.fontSizeXs,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: AppSizes.sm),
                        Text(
                          '${(s.value * t).round()} (${(((s.value / total) * 100) * t).round()}%)',
                          style: TextStyle(
                            fontSize: AppSizes.fontSizeXs,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            );

            if (isWide) {
              return Row(
                children: [
                  chart,
                  const SizedBox(width: AppSizes.mdLg),
                  Expanded(child: legend),
                ],
              );
            }

            return Column(
              children: [
                chart,
                const SizedBox(height: AppSizes.md),
                legend,
              ],
            );
          },
        );
      },
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({
    required this.slices,
    required this.total,
    required this.progress,
  });

  final List<ChartSlice> slices;
  final double total;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 14;
    const strokeWidth = 24.0;
    final rect = Rect.fromCircle(center: center, radius: radius);

    // Subtle background track
    final trackPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final nonZero = slices.where((s) => s.value > 0).toList();
    final gapAngle = nonZero.length > 1 ? 0.035 : 0.0;
    var startAngle = -math.pi / 2;

    for (final slice in nonZero) {
      final fullSweep = (slice.value / total) * 2 * math.pi;
      final sweep = fullSweep * progress;
      final drawSweep = math.max(0.0, sweep - gapAngle * progress);
      if (drawSweep <= 0) {
        startAngle += sweep;
        continue;
      }
      final paint = Paint()
        ..color = slice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        rect,
        startAngle + (gapAngle * progress) / 2,
        drawSweep,
        false,
        paint,
      );
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.slices != slices ||
      oldDelegate.total != total ||
      oldDelegate.progress != progress;
}

/// Vertical single or grouped bar chart that animates bars smoothly from 0
/// using a [CustomPainter] driven by an [AnimationController] (zero widget rebuilds).
class ReportBarChart extends StatefulWidget {
  const ReportBarChart({
    super.key,
    required this.groups,
    required this.primaryColor,
    required this.primaryLabel,
    this.secondaryColor,
    this.secondaryLabel,
    this.unit = '',
    this.height = 190,
  });

  final List<BarGroupData> groups;
  final Color primaryColor;
  final String primaryLabel;
  final Color? secondaryColor;
  final String? secondaryLabel;
  final String unit;
  final double height;

  @override
  State<ReportBarChart> createState() => _ReportBarChartState();
}

class _ReportBarChartState extends State<ReportBarChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void didUpdateWidget(covariant ReportBarChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.groups != widget.groups) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.groups.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.lg),
        child: Center(
          child: Text('No data available for chart', style: AppTextStyles.caption),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: AppSizes.borderRadiusXl,
          runSpacing: AppSizes.xsSm,
          children: [
            _LegendDot(color: widget.primaryColor, label: widget.primaryLabel),
            if (widget.secondaryColor != null && widget.secondaryLabel != null)
              _LegendDot(
                color: widget.secondaryColor!,
                label: widget.secondaryLabel!,
              ),
          ],
        ),
        const SizedBox(height: AppSizes.smMd),
        RepaintBoundary(
          child: SizedBox(
            height: widget.height,
            width: double.infinity,
            child: CustomPaint(
              painter: _BarChartPainter(
                groups: widget.groups,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                unit: widget.unit,
                animation: _anim,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _BarChartPainter extends CustomPainter {
  _BarChartPainter({
    required this.groups,
    required this.primaryColor,
    required this.secondaryColor,
    required this.unit,
    required this.animation,
  }) : super(repaint: animation);

  final List<BarGroupData> groups;
  final Color primaryColor;
  final Color? secondaryColor;
  final String unit;
  final Animation<double> animation;

  String _fmt(double v, double target) {
    if (target == target.roundToDouble()) {
      return v.round().toString();
    }
    return v.toStringAsFixed(1);
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (groups.isEmpty) return;

    const topPad = 18.0;
    const bottomPad = 28.0;
    final chartH = size.height - topPad - bottomPad;
    if (chartH <= 0) return;

    double maxVal = 0;
    for (final g in groups) {
      maxVal = math.max(maxVal, g.primaryValue);
      if (g.secondaryValue != null) {
        maxVal = math.max(maxVal, g.secondaryValue!);
      }
    }
    if (maxVal <= 0) maxVal = 1;

    final t = animation.value;
    final baseY = topPad + chartH;

    // Subtle baseline + 2 horizontal gridlines
    final gridPaint = Paint()
      ..color = AppColors.border.withValues(alpha: 0.7)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, baseY), Offset(size.width, baseY), gridPaint);
    canvas.drawLine(
      Offset(0, topPad + chartH * 0.5),
      Offset(size.width, topPad + chartH * 0.5),
      gridPaint,
    );

    final colW = size.width / groups.length;
    final primaryPaint = Paint()..color = primaryColor;
    final secondaryPaint =
        secondaryColor != null ? (Paint()..color = secondaryColor!) : null;

    for (var i = 0; i < groups.length; i++) {
      final g = groups[i];
      final centerX = colW * (i + 0.5);
      final hasSecond = g.secondaryValue != null && secondaryPaint != null;
      final barW = hasSecond
          ? math.min(18.0, colW * 0.24)
          : math.min(28.0, colW * 0.38);
      const gap = 4.0;

      // Primary bar
      final pVal = g.primaryValue * t;
      final pH = math.max(2.0, (pVal / maxVal).clamp(0.0, 1.0) * chartH);
      final pLeft = hasSecond ? centerX - barW - gap / 2 : centerX - barW / 2;
      final pRect = RRect.fromRectAndCorners(
        Rect.fromLTWH(pLeft, baseY - pH, barW, pH),
        topLeft: const Radius.circular(6),
        topRight: const Radius.circular(6),
      );
      canvas.drawRRect(pRect, primaryPaint);

      // Primary value label
      final pTp = TextPainter(
        text: TextSpan(
          text: '${_fmt(pVal, g.primaryValue)}$unit',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      pTp.paint(
        canvas,
        Offset(pLeft + barW / 2 - pTp.width / 2, baseY - pH - pTp.height - 2),
      );

      // Secondary bar
      if (hasSecond) {
        final sTarget = g.secondaryValue!;
        final sVal = sTarget * t;
        final sH = math.max(2.0, (sVal / maxVal).clamp(0.0, 1.0) * chartH);
        final sLeft = centerX + gap / 2;
        final sRect = RRect.fromRectAndCorners(
          Rect.fromLTWH(sLeft, baseY - sH, barW, sH),
          topLeft: const Radius.circular(6),
          topRight: const Radius.circular(6),
        );
        canvas.drawRRect(sRect, secondaryPaint);

        final sTp = TextPainter(
          text: TextSpan(
            text: '${_fmt(sVal, sTarget)}$unit',
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        sTp.paint(
          canvas,
          Offset(sLeft + barW / 2 - sTp.width / 2, baseY - sH - sTp.height - 2),
        );
      }

      // X-axis category label
      final labelTp = TextPainter(
        text: TextSpan(
          text: g.label,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
        textAlign: TextAlign.center,
        maxLines: 2,
        ellipsis: '…',
        textDirection: TextDirection.ltr,
      )..layout(maxWidth: colW - 6);
      labelTp.paint(
        canvas,
        Offset(centerX - labelTp.width / 2, baseY + 6),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BarChartPainter oldDelegate) =>
      oldDelegate.groups != groups ||
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.secondaryColor != secondaryColor;
}

/// Dual-series line chart that animates smoothly from 0 baseline to target values.
class ReportLineChart extends StatelessWidget {
  const ReportLineChart({
    super.key,
    required this.labels,
    required this.seriesA,
    required this.seriesB,
    required this.labelA,
    required this.labelB,
    required this.colorA,
    required this.colorB,
    this.height = 175,
  });

  final List<String> labels;
  final List<double> seriesA;
  final List<double> seriesB;
  final String labelA;
  final String labelB;
  final Color colorA;
  final Color colorB;
  final double height;

  @override
  Widget build(BuildContext context) {
    if (labels.isEmpty || (seriesA.isEmpty && seriesB.isEmpty)) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.lg),
        child: Center(
          child: Text(
            'No hourly trend data available',
            style: AppTextStyles.caption,
          ),
        ),
      );
    }

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: AppSizes.borderRadiusXl,
              runSpacing: AppSizes.xsSm,
              children: [
                _LegendDot(color: colorA, label: labelA),
                _LegendDot(color: colorB, label: labelB),
              ],
            ),
            const SizedBox(height: AppSizes.smMd),
            SizedBox(
              height: height,
              width: double.infinity,
              child: CustomPaint(
                painter: _LineChartPainter(
                  labels: labels,
                  seriesA: seriesA,
                  seriesB: seriesB,
                  colorA: colorA,
                  colorB: colorB,
                  progress: t,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _LineChartPainter extends CustomPainter {
  const _LineChartPainter({
    required this.labels,
    required this.seriesA,
    required this.seriesB,
    required this.colorA,
    required this.colorB,
    required this.progress,
  });

  final List<String> labels;
  final List<double> seriesA;
  final List<double> seriesB;
  final Color colorA;
  final Color colorB;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 34.0;
    const rightPad = 12.0;
    const topPad = 10.0;
    const bottomPad = 24.0;

    final chartW = size.width - leftPad - rightPad;
    final chartH = size.height - topPad - bottomPad;
    if (chartW <= 0 || chartH <= 0) return;

    double maxVal = 10;
    for (final v in seriesA) {
      maxVal = math.max(maxVal, v);
    }
    for (final v in seriesB) {
      maxVal = math.max(maxVal, v);
    }
    maxVal = (maxVal * 1.15).ceilToDouble();

    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;

    // Draw 3 horizontal gridlines + Y-axis labels
    const steps = 3;
    for (var i = 0; i <= steps; i++) {
      final t = i / steps;
      final y = topPad + chartH * (1 - t);
      canvas.drawLine(Offset(leftPad, y), Offset(leftPad + chartW, y), gridPaint);

      final val = (maxVal * t).round().toString();
      final tp = TextPainter(
        text: TextSpan(
          text: val,
          style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - tp.height / 2));
    }

    void drawSeries(List<double> values, Color color) {
      if (values.isEmpty) return;
      final count = values.length;
      final points = <Offset>[];
      for (var i = 0; i < count; i++) {
        final x = count == 1
            ? leftPad + chartW / 2
            : leftPad + (i / (count - 1)) * chartW;
        final animVal = values[i] * progress;
        final y = topPad + chartH * (1 - (animVal / maxVal).clamp(0.0, 1.0));
        points.add(Offset(x, y));
      }

      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }

      // Subtle gradient fill under line
      final fillPath = Path.from(path)
        ..lineTo(points.last.dx, topPad + chartH)
        ..lineTo(points.first.dx, topPad + chartH)
        ..close();
      final fillPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            color.withValues(alpha: 0.18 * progress),
            color.withValues(alpha: 0.0),
          ],
        ).createShader(Rect.fromLTWH(leftPad, topPad, chartW, chartH));
      canvas.drawPath(fillPath, fillPaint);

      final linePaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round;
      canvas.drawPath(path, linePaint);

      final dotPaint = Paint()..color = color;
      final innerPaint = Paint()..color = Colors.white;
      for (final p in points) {
        canvas.drawCircle(p, 4.2, dotPaint);
        canvas.drawCircle(p, 2.0, innerPaint);
      }
    }

    drawSeries(seriesA, colorA);
    drawSeries(seriesB, colorB);

    // X-axis labels
    final n = labels.length;
    for (var i = 0; i < n; i++) {
      final x = n == 1
          ? leftPad + chartW / 2
          : leftPad + (i / (n - 1)) * chartW;
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(fontSize: 10, color: AppColors.textSecondary),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(x - tp.width / 2, topPad + chartH + 6));
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) =>
      oldDelegate.seriesA != seriesA ||
      oldDelegate.seriesB != seriesB ||
      oldDelegate.labels != labels ||
      oldDelegate.progress != progress;
}

/// Horizontal bar breakdown list that animates from 0 to target width & count.
class ReportHorizontalBars extends StatelessWidget {
  const ReportHorizontalBars({
    super.key,
    required this.items,
    this.suffix = '',
  });

  final List<ChartSlice> items;
  final String suffix;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSizes.md),
        child: Center(
          child: Text('No records to display', style: AppTextStyles.caption),
        ),
      );
    }

    final maxVal = items.fold<double>(1, (m, i) => math.max(m, i.value));

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeOutCubic,
      builder: (context, t, _) {
        return Column(
          children: [
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSizes.cardRadiusSm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.label,
                            style: const TextStyle(
                              fontSize: AppSizes.fontSizeXs,
                              fontWeight: FontWeight.w600,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          '${(item.value * t).round()}$suffix',
                          style: TextStyle(
                            fontSize: AppSizes.fontSizeXs,
                            fontWeight: FontWeight.w700,
                            color: item.color,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSizes.xs),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppSizes.cardRadiusXs),
                      child: LinearProgressIndicator(
                        value: ((item.value / maxVal) * t).clamp(0.0, 1.0),
                        minHeight: AppSizes.sm,
                        backgroundColor: AppColors.tint(item.color, 0.14),
                        color: item.color,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: AppSizes.iconXxs,
          height: AppSizes.iconXxs,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(AppSizes.xxs),
          ),
        ),
        const SizedBox(width: AppSizes.xsSm),
        Text(
          label,
          style: const TextStyle(
            fontSize: AppSizes.fontSizeCaptionSm,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
