import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/notes/note_editor.dart';
import 'package:mr_mm/modules/notes/notes_screen.dart';
import 'package:mr_mm/shared/components.dart';

class AddNoteScreen extends StatelessWidget {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  AddNoteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AddNoteSuccessState) {
          showToast(text: 'Added successfully!', state: ToastStates.SUCCESS);
          titleController.clear();
          bodyController.clear();
        }
      },
      builder: (context, state) {
        return NoteEditor(
          pageTitle: 'New note',
          saveTooltip: 'Save',
          formKey: formKey,
          title: titleController,
          body: bodyController,
          loading: state is AddNoteLoadingState,
          onBack: () {
            cubit.getNotes();
            navigateTo(context, const NotesScreen());
          },
          onSave: () {
            if (formKey.currentState!.validate()) {
              cubit.addNote(
                  title: titleController.text,
                  body: bodyController.text,
                  time: noteDate(DateTime.now()));
            }
          },
        );
      },
    );
  }
}
