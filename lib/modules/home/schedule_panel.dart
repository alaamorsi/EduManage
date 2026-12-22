import 'package:flutter/material.dart';
import 'package:mr_mm/modules/schedule/lesson_time.dart';
import 'package:mr_mm/shared/components.dart';

/// The way into the schedule. Shows what is next when lessons are loaded.
class SchedulePanel extends StatelessWidget {
  /// Lessons that haven't started yet, soonest first.
  final List<LessonTime> upcoming;
  final bool loading;

  /// How many lessons to list below the next one.
  final int laterCount;
  final VoidCallback onTap;

  const SchedulePanel({
    super.key,
    required this.upcoming,
    this.loading = false,
    this.laterCount = 3,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.panelMuted;
    return AppCard(
      color: context.colors.panel,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
      onTap: onTap,
      child: ConstrainedBox(
        constraints:
            BoxConstraints(minHeight: loading && upcoming.isEmpty ? 212 : 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text('Schedule',
                      style: context.text.titleMedium!
                          .copyWith(color: AppColors.onPanel)),
                ),
                Icon(Icons.arrow_forward, size: 20, color: muted),
              ],
            ),
            const SizedBox(height: 22),
            if (upcoming.isEmpty)
              _empty(context)
            else ...[
              _next(context, upcoming.first),
              for (final lesson in upcoming.skip(1).take(laterCount))
                _later(context, lesson),
            ],
          ],
        ),
      ),
    );
  }

  Widget _empty(BuildContext context) {
    final muted = context.colors.panelMuted;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(loading ? 'Opening your planner' : 'No upcoming lessons',
              style: context.text.headlineSmall!
                  .copyWith(color: loading ? muted : AppColors.onPanel)),
          if (!loading) ...[
            const SizedBox(height: 4),
            Text('Your next lesson and its time show up here.',
                style: context.text.bodyMedium!.copyWith(color: muted)),
          ],
        ],
      ),
    );
  }

  Widget _next(BuildContext context, LessonTime lesson) {
    final text = context.text;
    final day = lesson.relativeDay == null
        ? lesson.fullDate
        : '${lesson.relativeDay}, ${lesson.dayAndMonth}';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(TextSpan(children: [
          TextSpan(
              text: lesson.clock,
              style: text.displaySmall!.tabular
                  .copyWith(color: context.colors.accent)),
          TextSpan(
              text: ' ${lesson.period}',
              style: text.titleMedium!.copyWith(color: context.colors.accent)),
        ])),
        const SizedBox(height: 6),
        Text(lesson.lesson.subject,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.headlineSmall!.copyWith(color: AppColors.onPanel)),
        const SizedBox(height: 2),
        Text(day,
            style: text.bodyMedium!.tabular
                .copyWith(color: context.colors.panelMuted)),
        const SizedBox(height: 18),
      ],
    );
  }

  Widget _later(BuildContext context, LessonTime lesson) {
    final small = context.text.labelMedium!.tabular;
    final muted = small.copyWith(color: context.colors.panelMuted);
    return Column(
      children: [
        Divider(color: context.colors.panelLine),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              SizedBox(
                width: MediaQuery.textScalerOf(context).scale(76),
                child: Text('${lesson.clock} ${lesson.period}', style: muted),
              ),
              Expanded(
                child: Text(lesson.lesson.subject,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: small.copyWith(color: AppColors.onPanel)),
              ),
              const SizedBox(width: 12),
              Text(lesson.shortDate, style: muted),
            ],
          ),
        ),
      ],
    );
  }
}
