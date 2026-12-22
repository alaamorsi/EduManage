import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/modules/notes/add_note_screen.dart';
import 'package:mr_mm/modules/notes/note_card.dart';
import 'package:mr_mm/modules/notes/update_note_screen.dart';
import 'package:mr_mm/shared/components.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return PageScaffold(
      title: 'Notes',
      onBack: () => navigateAndFinish(context, const HomeScreen()),
      floatingActionButton: AddButton(
        tooltip: 'Add a new note',
        onPressed: () => navigateTo(context, AddNoteScreen()),
      ),
      body: BlocBuilder<AppCubit, AppStates>(
        buildWhen: (_, state) =>
            state is GetNotesLoadingState ||
            state is GetNotesSuccessState ||
            state is GetNotesEmptyState ||
            state is GetNotesErrorState,
        builder: (context, state) {
          if (state is GetNotesLoadingState) return const LoadingMessage();
          if (cubit.notesList.isEmpty) {
            return const EmptyMessage(
              icon: Icons.sticky_note_2_outlined,
              title: 'No notes found',
              hint: 'Add a note to keep it here.',
            );
          }
          final notes = cubit.notesList.reversed.toList();
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
            itemCount: notes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => NoteCard(
              note: notes[index],
              onTap: () => navigateTo(
                  context,
                  UpdateNoteScreen(
                      title: notes[index].title, body: notes[index].body)),
            ),
          );
        },
      ),
    );
  }
}
