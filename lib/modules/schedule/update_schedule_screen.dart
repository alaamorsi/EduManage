import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/schedule/schedule_fields.dart';
import 'package:mr_mm/modules/schedule/schedule_screen.dart';
import 'package:mr_mm/shared/components.dart';

class UpdateScheduleScreen extends StatelessWidget {
  final subjectController = TextEditingController();
  final monthController = TextEditingController();
  final dayController = TextEditingController();
  final hourController = TextEditingController();
  final minuteController = TextEditingController();
  final typeController = TextEditingController();
  final String subject;
  final String month;
  final String day;
  final String hour;
  final String minute;
  final String type;
  final formKey = GlobalKey<FormState>();

  UpdateScheduleScreen(
      {super.key,
      required this.subject,
      required this.month,
      required this.day,
      required this.hour,
      required this.minute,
      required this.type});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    subjectController.text = subject;
    monthController.text = month;
    dayController.text = day;
    hourController.text = hour;
    minuteController.text = minute;
    typeController.text = type;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is UpdateScheduleSuccessState) {
          showToast(text: 'Updated successfully!', state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) {
        return PageScaffold(
          title: 'Edit lesson',
          onBack: () {
            cubit.getSchedules();
            navigateTo(context, const ScheduleScreen());
          },
          body: FormBody(
            formKey: formKey,
            submitLabel: 'Update',
            loading: state is UpdateScheduleLoadingState,
            onSubmit: () {
              if (formKey.currentState!.validate()) {
                cubit.updateSchedule(
                    sSubject: subject,
                    nSubject: subjectController.text,
                    nMonth: monthController.text,
                    nDay: dayController.text,
                    nHour: int.parse(hourController.text),
                    nMinute: int.parse(minuteController.text),
                    nType: typeController.text);
              }
            },
            children: [
              ScheduleFields(
                subject: subjectController,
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
