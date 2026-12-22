import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/modules/students/add_student_details_screen.dart';
import 'package:mr_mm/modules/students/exam_row.dart';
import 'package:mr_mm/modules/students/student_row.dart';
import 'package:mr_mm/modules/students/student_screen.dart';
import 'package:mr_mm/modules/students/update_student_details_screen.dart';
import 'package:mr_mm/shared/components.dart';

class StudentDetailsScreen extends StatelessWidget {
  final StudentModel model;

  const StudentDetailsScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return PageScaffold(
      title: 'Exam results',
      onBack: () => navigateTo(context, StudentScreen()),
      floatingActionButton: AddButton(
        tooltip: 'Add student exams',
        onPressed: () =>
            navigateTo(context, AddStudentDetailsScreen(model: model)),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: StudentHeader(student: model),
          ),
          Expanded(
            child: BlocBuilder<AppCubit, AppStates>(
              buildWhen: (_, state) =>
                  state is GetStudentsDetailsLoadingState ||
                  state is GetStudentsDetailsSuccessState ||
                  state is GetStudentsDetailsEmptyState ||
                  state is GetStudentsDetailsErrorState,
              builder: (context, state) {
                if (state is GetStudentsDetailsLoadingState) {
                  return const LoadingMessage();
                }
                if (cubit.studentDetailsList.isEmpty) {
                  return const EmptyMessage(
                    icon: Icons.fact_check_outlined,
                    title: 'No exam results yet',
                    hint: 'Add an exam with its grade and maximum mark.',
                  );
                }
                return _results(cubit.studentDetailsList);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _results(List<StudentDetailsModel> results) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 96),
      child: AppCard(
        padding: EdgeInsets.zero,
        child: ListView.builder(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 6),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: results.length,
          itemBuilder: (context, index) => ExamRow(
            item: results[index],
            onTap: () => _edit(context, results[index]),
          ),
        ),
      ),
    );
  }

  void _edit(BuildContext context, StudentDetailsModel item) => navigateTo(
      context,
      UpdateStudentDetailsScreen(
          model: model,
          sExam: item.exam,
          exam: item.exam,
          degree: formatGrade(item.degree),
          maxDegree: formatGrade(item.maxDegree)));
}
