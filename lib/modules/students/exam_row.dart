import 'package:flutter/material.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/shared/components.dart';

/// 42.0 reads as "42", 42.5 stays "42.5".
String formatGrade(double value) =>
    value == value.roundToDouble() ? value.toStringAsFixed(0) : '$value';

/// One exam with the grade out of its maximum. Tap to edit.
class ExamRow extends StatelessWidget {
  final StudentDetailsModel item;
  final VoidCallback onTap;

  const ExamRow({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (Color color, String? remark) = item.degree == item.maxDegree
        ? (colors.success, 'Full mark')
        : item.degree < item.maxDegree / 2
            ? (colors.danger, 'Below half')
            : (colors.ink, null);
    final share = item.maxDegree > 0
        ? (item.degree / item.maxDegree).clamp(0.0, 1.0)
        : 0.0;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.exam, style: context.text.titleMedium),
                      if (remark != null)
                        Text(remark,
                            style: context.text.labelSmall!
                                .copyWith(color: color)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Text.rich(TextSpan(children: [
                  TextSpan(
                      text: formatGrade(item.degree),
                      style: context.text.titleLarge!.tabular
                          .copyWith(color: color)),
                  TextSpan(
                      text: ' / ${formatGrade(item.maxDegree)}',
                      style: context.text.bodyMedium!.tabular),
                ])),
              ],
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: LinearProgressIndicator(
                  value: share,
                  minHeight: 4,
                  color: color,
                  backgroundColor: colors.hairline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
