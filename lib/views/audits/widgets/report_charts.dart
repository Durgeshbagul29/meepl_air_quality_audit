import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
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

/// Donut / Pie chart with center summary and interactive-looking legend.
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
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text('No data available for chart', style: AppTextStyles.caption),
        ),
      );
    }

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
                painter: _DonutPainter(slices: slices, total: total),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    centerValue,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    centerLabel,
                    style: const TextStyle(
                      fontSize: 11,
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
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: s.color,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        s.label,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${s.value.toInt()} (${((s.value / total) * 100).round()}%)',
                      style: TextStyle(
                        fontSize: 12,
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
              const SizedBox(width: 20),
              Expanded(child: legend),
            ],
          );
        }

        return Column(
          children: [
            chart,
            const SizedBox(height: 16),
            legend,
          ],
        );
      },
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({required this.slices, required this.total});

  final List<ChartSlice> slices;
  final double total;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 14;
    const strokeWidth = 24.0;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final nonZero = slices.where((s) => s.value > 0).toList();
    final gapAngle = nonZero.length > 1 ? 0.035 : 0.0;
    var startAngle = -math.pi / 2;

    for (final slice in nonZero) {
      final sweep = (slice.value / total) * 2 * math.pi;
      final drawSweep = math.max(0.0, sweep - gapAngle);
      final paint = Paint()
        ..color = slice.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(rect, startAngle + gapAngle / 2, drawSweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.slices != slices || oldDelegate.total != total;
}

/// Vertical single or grouped bar chart with gridlines and value labels.
class ReportBarChart extends StatelessWidget {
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
  Widget build(BuildContext context) {
    if (groups.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text('No data available for chart', style: AppTextStyles.caption),
        ),
      );
    }

    double maxVal = 0;
    for (final g in groups) {
      maxVal = math.max(maxVal, g.primaryValue);
      if (g.secondaryValue != null) {
        maxVal = math.max(maxVal, g.secondaryValue!);
      }
    }
    if (maxVal <= 0) maxVal = 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            _LegendDot(color: primaryColor, label: primaryLabel),
            if (secondaryColor != null && secondaryLabel != null)
              _LegendDot(color: secondaryColor!, label: secondaryLabel!),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: height,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (final g in groups)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _BarGroupColumn(
                      group: g,
                      maxVal: maxVal,
                      primaryColor: primaryColor,
                      secondaryColor: secondaryColor,
                      unit: unit,
                      maxBarHeight: height - 46,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BarGroupColumn extends StatelessWidget {
  const _BarGroupColumn({
    required this.group,
    required this.maxVal,
    required this.primaryColor,
    required this.secondaryColor,
    required this.unit,
    required this.maxBarHeight,
  });

  final BarGroupData group;
  final double maxVal;
  final Color primaryColor;
  final Color? secondaryColor;
  final String unit;
  final double maxBarHeight;

  String _fmt(double v) =>
      v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

  @override
  Widget build(BuildContext context) {
    final h1 = (group.primaryValue / maxVal).clamp(0.0, 1.0) * maxBarHeight;
    final h2 = group.secondaryValue == null
        ? null
        : (group.secondaryValue! / maxVal).clamp(0.0, 1.0) * maxBarHeight;

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${_fmt(group.primaryValue)}$unit',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Container(
                    width: h2 == null ? 24 : 14,
                    height: math.max(4, h1),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            if (h2 != null && secondaryColor != null) ...[
              const SizedBox(width: 4),
              Flexible(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${_fmt(group.secondaryValue!)}$unit',
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 3),
                    Container(
                      width: 14,
                      height: math.max(4, h2),
                      decoration: BoxDecoration(
                        color: secondaryColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(6),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(
          group.label,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 11,
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// Dual-series line chart for hourly PM10 & PM2.5 trends.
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
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Center(
          child: Text('No hourly trend data available', style: AppTextStyles.caption),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 14,
          runSpacing: 6,
          children: [
            _LegendDot(color: colorA, label: labelA),
            _LegendDot(color: colorB, label: labelB),
          ],
        ),
        const SizedBox(height: 12),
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
            ),
          ),
        ),
      ],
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
  });

  final List<String> labels;
  final List<double> seriesA;
  final List<double> seriesB;
  final Color colorA;
  final Color colorB;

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
        final y = topPad + chartH * (1 - (values[i] / maxVal).clamp(0.0, 1.0));
        points.add(Offset(x, y));
      }

      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (var i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }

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
      oldDelegate.labels != labels;
}

/// Horizontal bar breakdown list (e.g. Ward activity or Compliance rates).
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
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Center(
          child: Text('No records to display', style: AppTextStyles.caption),
        ),
      );
    }

    final maxVal = items.fold<double>(1, (m, i) => math.max(m, i.value));

    return Column(
      children: [
        for (final item in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.label,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      '${item.value.toInt()}$suffix',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: item.color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: (item.value / maxVal).clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: AppColors.tint(item.color, 0.14),
                    color: item.color,
                  ),
                ),
              ],
            ),
          ),
      ],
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
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
