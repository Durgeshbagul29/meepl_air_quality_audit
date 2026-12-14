import 'package:flutter/material.dart';

import 'package:meepl_air_quality_audit/utils/constants/colors.dart';
import 'package:meepl_air_quality_audit/utils/constants/sizes.dart';

/// Horizontally scrollable table with a green header row. Cells are widgets.
class FormTable extends StatelessWidget {
  const FormTable({super.key, required this.headers, required this.widths, required this.rows, this.highlightLast = false});
  final List<String> headers;
  final List<double> widths;
  final List<List<Widget>> rows;
  final bool highlightLast;

  @override
  Widget build(BuildContext context) {
    assert(headers.length == widths.length);
    final palette = AppColors.of(context);
    final cols = {for (var i = 0; i < widths.length; i++) i: FixedColumnWidth(widths[i])};
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusLg),
        color: Colors.white,
      ),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Table(
          columnWidths: cols,
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: const TableBorder(
            horizontalInside: BorderSide(color: AppColors.border),
            verticalInside: BorderSide(color: AppColors.border),
          ),
          children: [
            TableRow(
              decoration: BoxDecoration(color: palette.primaryLight),
              children: [
                for (final h in headers)
                  Padding(
                    padding: const EdgeInsets.all(AppSizes.cardRadiusSm),
                    child: Text(h,
                        style: TextStyle(fontWeight: FontWeight.w700, fontSize: AppSizes.fontSizeXs, color: palette.primaryDark)),
                  ),
              ],
            ),
            for (var r = 0; r < rows.length; r++)
              TableRow(
                decoration: BoxDecoration(
                    color: (highlightLast && r == rows.length - 1) ? palette.background : Colors.white),
                children: [
                  for (final c in rows[r])
                    Padding(padding: const EdgeInsets.symmetric(horizontal: AppSizes.sm, vertical: AppSizes.sm), child: c),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Small read-only cell text.
class CellText extends StatelessWidget {
  const CellText(this.text, {super.key, this.bold = false, this.color});
  final String text;
  final bool bold;
  final Color? color;
  @override
  Widget build(BuildContext context) => Text(text,
      style: TextStyle(fontSize: AppSizes.fontSizeSm, fontWeight: bold ? FontWeight.w600 : FontWeight.w400, color: color));
}
