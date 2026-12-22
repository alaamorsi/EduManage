import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/modules/students/add_student_screen.dart';
import 'package:mr_mm/modules/students/student_details_screen.dart';
import 'package:mr_mm/modules/students/student_row.dart';
import 'package:mr_mm/shared/components.dart';

class StudentScreen extends StatelessWidget {
  final searchController = TextEditingController();

  StudentScreen({super.key});

  static bool _isListState(AppStates state) =>
      state is GetStudentsLoadingState ||
      state is GetStudentsSuccessState ||
      state is GetStudentsEmptyState ||
      state is GetStudentsErrorState ||
      state is SearchStudentLoadingState ||
      state is SearchStudentSuccessState ||
      state is SearchStudentEmptyState ||
      state is SearchStudentErrorState;

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return PageScaffold(
      title: 'Students',
      onBack: () => navigateAndFinish(context, const HomeScreen()),
      floatingActionButton: AddButton(
        tooltip: 'Add a new student',
        onPressed: () => navigateTo(context, AddStudentScreen()),
      ),
      body: BlocBuilder<AppCubit, AppStates>(
        buildWhen: (_, state) => _isListState(state),
        builder: (context, state) {
          final loading = state is GetStudentsLoadingState ||
              state is SearchStudentLoadingState;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _searchBar(cubit, loading),
              Expanded(
                child: loading
                    ? const LoadingMessage()
                    : cubit.studentList.isEmpty
                        ? EmptyMessage(
                            icon: Icons.people_outline,
                            title: 'No students found',
                            hint: state is SearchStudentEmptyState
                                ? 'Try a shorter part of the name.'
                                : 'Add a student to start your list.',
                          )
                        : _list(cubit),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _searchBar(AppCubit cubit, bool loading) {
    void search() =>
        cubit.searchStudentByName(searchName: searchController.text);
    return Builder(
      builder: (context) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              textInputAction: TextInputAction.search,
              controller: searchController,
              style: context.text.bodyLarge,
              onFieldSubmitted: (value) {
                if (value.isNotEmpty) search();
              },
              decoration: InputDecoration(
                hintText: 'Search by name',
                suffixIcon: IconButton(
                  tooltip: 'Search',
                  onPressed: search,
                  icon: const Icon(Icons.search),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 16, 4, 10),
              child: Text(
                loading || cubit.studentList.isEmpty
                    ? ''
                    : countOf(cubit.studentList.length, 'student'),
                style: context.text.labelSmall!.tabular,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _list(AppCubit cubit) {
    final students = cubit.studentList.reversed.toList();
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 96),
      child: Builder(
        builder: (context) => AppCard(
          padding: EdgeInsets.zero,
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: students.length,
            separatorBuilder: (_, __) => const Divider(indent: 74),
            itemBuilder: (context, index) => StudentRow(
              student: students[index],
              onTap: () => _open(context, students[index]),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _open(BuildContext context, StudentModel student) async {
    await AppCubit.get(context).getStudentDetails(studentName: student.name);
    if (!context.mounted) return;
    navigateTo(context, StudentDetailsScreen(model: student));
  }
}
