import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/schedule/schedule_fields.dart';
import 'package:mr_mm/modules/schedule/schedule_screen.dart';
import 'package:mr_mm/shared/components.dart';

class AddScheduleScreen extends StatelessWidget {
  final scheduleSubjectController = TextEditingController();
  final monthController = TextEditingController();
  final dayController = TextEditingController();
  final hourController = TextEditingController();
  final minuteController = TextEditingController();
  final typeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  AddScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AddScheduleSuccessState) {
          showToast(text: 'Added successfully!', state: ToastStates.SUCCESS);
          scheduleSubjectController.clear();
          monthController.clear();
          dayController.clear();
          hourController.clear();
          minuteController.clear();
          typeController.clear();
        }
      },
      builder: (context, state) {
        return PageScaffold(
          title: 'Add lesson',
          onBack: () {
            cubit.getSchedules();
            navigateTo(context, const ScheduleScreen());
          },
          body: FormBody(
            formKey: formKey,
            submitLabel: 'Add lesson',
            loading: state is AddScheduleLoadingState,
            onSubmit: () {
              if (formKey.currentState!.validate()) {
                cubit.addSchedule(
                    subject: scheduleSubjectController.text,
                    month: monthController.text,
                    day: dayController.text,
                    hour: int.parse(hourController.text),
                    minute: int.parse(minuteController.text),
                    type: typeController.text);
              }
            },
            children: [
              ScheduleFields(
                subject: scheduleSubjectController,
                month: monthController,
                day: dayController,
                hour: hourController,
                minute: minuteController,
                type: typeController,
              ),
            ],
          ),
        );
      },
    );
  }
}
