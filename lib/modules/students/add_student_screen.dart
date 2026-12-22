import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/students/student_screen.dart';
import 'package:mr_mm/shared/components.dart';

class AddStudentScreen extends StatelessWidget {
  AddStudentScreen({super.key});

  final nameController = TextEditingController();
  final stageController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AddStudentSuccessState) {
          showToast(text: 'Added successfully!', state: ToastStates.SUCCESS);
          nameController.clear();
          stageController.clear();
        }
      },
      builder: (context, state) {
        return PageScaffold(
          title: 'Add a new student',
          onBack: () {
            cubit.getStudents();
            navigateTo(context, StudentScreen());
          },
          body: FormBody(
            formKey: formKey,
            submitLabel: 'Add student',
            loading: state is AddStudentLoadingState,
            onSubmit: () {
              if (formKey.currentState!.validate()) {
                cubit.addStudent(
                    name: nameController.text, stage: stageController.text);
              }
            },
            children: [
              AppTextField(
                label: 'Name',
                controller: nameController,
                validator: (value) =>
                    value!.isEmpty ? 'Student name can\'t be empty' : null,
              ),
              const SizedBox(height: 20),
              AppDropdownField(
                label: 'Stage',
                controller: stageController,
                options: const [
                  'Primary stage',
                  'Middle stage',
                  'Secondary stage'
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
