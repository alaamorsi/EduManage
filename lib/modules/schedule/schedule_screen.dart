import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/modules/schedule/add_schedule_screen.dart';
import 'package:mr_mm/modules/schedule/lesson_row.dart';
import 'package:mr_mm/modules/schedule/lesson_time.dart';
import 'package:mr_mm/modules/schedule/update_schedule_screen.dart';
import 'package:mr_mm/shared/components.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return PageScaffold(
      title: 'Schedule',
      onBack: () => navigateAndFinish(context, const HomeScreen()),
      floatingActionButton: AddButton(
        tooltip: 'Add a new schedule',
        onPressed: () => navigateTo(context, AddScheduleScreen()),
      ),
      body: BlocBuilder<AppCubit, AppStates>(
        buildWhen: (_, state) =>
            state is GetSchedulesLoadingState ||
            state is GetSchedulesSuccessState ||
            state is GetSchedulesEmptyState ||
            state is GetSchedulesErrorState,
        builder: (context, state) {
          if (state is GetSchedulesLoadingState) return const LoadingMessage();
          if (cubit.scheduleList.isEmpty) {
            return const EmptyMessage(
              icon: Icons.event_note_outlined,
              title: 'No schedules found',
              hint: 'Add a lesson to see it here by day.',
            );
          }
          return _days(cubit);
        },
      ),
    );
  }

  Widget _days(AppCubit cubit) {
    final now = DateTime.now();
    final days = LessonDay.group(cubit.scheduleList, now);
    final next = LessonTime.upcoming(cubit.scheduleList, now).firstOrNull;
    final firstPast = days.indexWhere((day) => day.isPast);
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
      itemCount: days.length,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (index == firstPast)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 8, 4, 16),
                child: Text('Earlier', style: context.text.titleLarge),
              ),
            LessonDayCard(
              day: days[index],
              next: next,
              onTap: (lesson) => _edit(context, lesson),
            ),
          ],
        ),
      ),
    );
  }

  void _edit(BuildContext context, LessonTime time) {
    final lesson = time.lesson;
    navigateTo(
        context,
        UpdateScheduleScreen(
            subject: lesson.subject,
            month: lesson.month,
            day: lesson.day,
            hour: lesson.hour.toString(),
            minute: lesson.minute.toString(),
            type: lesson.type));
  }
}
