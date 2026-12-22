import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/modules/students/exam_fields.dart';
import 'package:mr_mm/modules/students/student_details_screen.dart';
import 'package:mr_mm/modules/students/student_row.dart';
import 'package:mr_mm/shared/components.dart';

class UpdateStudentDetailsScreen extends StatelessWidget {
  final examController = TextEditingController();
  final degreeController = TextEditingController();
  final maxDegreeController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final StudentModel model;
  final String sExam;
  final String exam;
  final String degree;
  final String maxDegree;

  UpdateStudentDetailsScreen(
      {super.key,
      required this.model,
      required this.sExam,
      required this.exam,
      required this.degree,
      required this.maxDegree});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    examController.text = exam;
    degreeController.text = degree;
    maxDegreeController.text = maxDegree;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is UpdateStudentDetailsSuccessState) {
          showToast(text: 'Updated successfully!', state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) {
        return PageScaffold(
          title: 'Edit exam result',
          onBack: () {
            cubit.getStudentDetails(studentName: model.name);
            navigateTo(context, StudentDetailsScreen(model: model));
          },
          body: FormBody(
            formKey: formKey,
            submitLabel: 'Update',
            loading: state is UpdateStudentDetailsLoadingState,
            onSubmit: () {
              if (formKey.currentState!.validate()) {
                cubit.updateStudentDetails(
                    studentName: model.name,
                    sExam: sExam,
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
