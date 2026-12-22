import 'package:flutter/material.dart';
import 'package:mr_mm/modules/schedule/lesson_time.dart';
import 'package:mr_mm/shared/components.dart';

/// One date with its lessons, like a day in a planner.
class LessonDayCard extends StatelessWidget {
  final LessonDay day;

  /// The next lesson of the whole schedule. It gets the accent.
  final LessonTime? next;
  final void Function(LessonTime lesson) onTap;

  const LessonDayCard(
      {super.key, required this.day, this.next, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final relative = day.first.relativeDay;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            children: [
              Text(day.first.fullDate,
                  style: context.text.titleSmall!.tabular.copyWith(
                      color: day.isPast ? context.colors.muted : null)),
              if (relative != null)
                Text(relative, style: context.text.labelSmall),
            ],
          ),
        ),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (final (index, lesson) in day.lessons.indexed) ...[
                if (index > 0) const Divider(indent: 16, endIndent: 16),
                LessonRow(
                  lesson: lesson,
                  isNext: identical(lesson.lesson, next?.lesson),
                  isPast: day.isPast,
                  onTap: () => onTap(lesson),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class LessonRow extends StatelessWidget {
  final LessonTime lesson;
  final bool isNext;
  final bool isPast;
  final VoidCallback onTap;

  const LessonRow({
    super.key,
    required this.lesson,
    this.isNext = false,
    this.isPast = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isPast ? context.colors.muted : context.colors.ink;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: IntrinsicHeight(
            child: Row(
              children: [
                SizedBox(
                  width: MediaQuery.textScalerOf(context).scale(80),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: LessonClock(lesson: lesson, color: color),
                  ),
                ),
                Container(
                  width: 3,
                  decoration: BoxDecoration(
                    color: isNext
                        ? context.colors.accent
                        : context.colors.hairline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(lesson.lesson.subject,
                          style:
                              context.text.titleMedium!.copyWith(color: color)),
                      if (isNext)
                        Text('Next lesson',
                            style: context.text.labelSmall!
                                .copyWith(color: context.colors.accentText)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "9:05 am" with a quieter period.
class LessonClock extends StatelessWidget {
  final LessonTime lesson;
  final Color color;

  const LessonClock({super.key, required this.lesson, required this.color});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(children: [
        TextSpan(
            text: lesson.clock,
            style: context.text.titleMedium!.tabular.copyWith(color: color)),
        TextSpan(text: ' ${lesson.period}', style: context.text.labelSmall),
      ]),
      maxLines: 1,
    );
  }
}
