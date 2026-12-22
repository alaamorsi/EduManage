import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/modules/students/exam_fields.dart';
import 'package:mr_mm/modules/students/student_details_screen.dart';
import 'package:mr_mm/modules/students/student_row.dart';
import 'package:mr_mm/shared/components.dart';

class AddStudentDetailsScreen extends StatelessWidget {
  final examController = TextEditingController();
  final degreeController = TextEditingController();
  final maxDegreeController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final StudentModel model;

  AddStudentDetailsScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AddStudentDetailsSuccessState) {
          showToast(text: 'Added successfully!', state: ToastStates.SUCCESS);
          examController.clear();
          degreeController.clear();
          maxDegreeController.clear();
        }
      },
      builder: (context, state) {
        return PageScaffold(
          title: 'Add exam result',
          onBack: () {
            cubit.getStudentDetails(studentName: model.name);
            navigateTo(context, StudentDetailsScreen(model: model));
          },
          body: FormBody(
            formKey: formKey,
            submitLabel: 'Add result',
            loading: state is AddStudentDetailsLoadingState,
            onSubmit: () {
              if (formKey.currentState!.validate()) {
                cubit.addStudentDetails(
                    studentName: model.name,
                    exam: examController.text,
                    degree: double.parse(degreeController.text),
                    maxDegree: double.parse(maxDegreeController.text));
              }
            },
            children: [
              StudentHeader(student: model),
              const SizedBox(height: 28),
              ExamFields(
                exam: examController,
                degree: degreeController,
                maxDegree: maxDegreeController,
              ),
            ],
          ),
        );
      },
    );
  }
}
