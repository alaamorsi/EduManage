import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/notes/note_editor.dart';
import 'package:mr_mm/modules/notes/notes_screen.dart';
import 'package:mr_mm/shared/components.dart';

class UpdateNoteScreen extends StatelessWidget {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final String title;
  final String body;
  final formKey = GlobalKey<FormState>();

  UpdateNoteScreen({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    titleController.text = title;
    bodyController.text = body;
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is UpdateNoteSuccessState) {
          showToast(text: 'Updated successfully!', state: ToastStates.SUCCESS);
        }
      },
      builder: (context, state) {
        return NoteEditor(
          pageTitle: 'Edit note',
          saveTooltip: 'Update',
          formKey: formKey,
          title: titleController,
          body: bodyController,
          loading: state is UpdateNoteLoadingState,
          onBack: () {
            cubit.getNotes();
            navigateTo(context, const NotesScreen());
          },
          onSave: () {
            if (formKey.currentState!.validate()) {
              cubit.updateNote(
                  sTitle: title,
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
