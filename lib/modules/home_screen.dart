import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/files/files_screen.dart';
import 'package:mr_mm/modules/home/home_tiles.dart';
import 'package:mr_mm/modules/home/schedule_panel.dart';
import 'package:mr_mm/modules/notes/notes_screen.dart';
import 'package:mr_mm/modules/schedule/lesson_time.dart';
import 'package:mr_mm/modules/schedule/schedule_screen.dart';
import 'package:mr_mm/modules/settings/settings_screen.dart';
import 'package:mr_mm/modules/students/student_screen.dart';
import 'package:mr_mm/shared/components.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _schedulesLoaded = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadOverview());
  }

  /// Fills the cubit's lists for the summary lines, and stops as soon as the
  /// teacher opens another screen, which loads its own list.
  Future<void> _loadOverview() async {
    final cubit = AppCubit.get(context);
    final loads = [cubit.getSchedules, cubit.getStudents, cubit.getNotes];
    for (final load in loads) {
      if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? true)) return;
      await load();
      if (mounted) setState(() => _schedulesLoaded = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const BrandMark(),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => navigateTo(context, const SettingsScreen()),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: PageWidth(
          child: BlocBuilder<AppCubit, AppStates>(
            builder: (context, state) => _content(AppCubit.get(context)),
          ),
        ),
      ),
    );
  }

  Widget _content(AppCubit cubit) {
    final now = DateTime.now();
    final name = cubit.model?.fName ?? '';
    final notes = cubit.notesList.length;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      children: [
        Text(DateFormat('EEEE, d MMMM').format(now),
            style: context.text.bodyMedium!.tabular),
        const SizedBox(height: 4),
        Text(name.isEmpty ? 'Welcome' : 'Welcome, $name',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.text.headlineMedium),
        const SizedBox(height: 24),
        SchedulePanel(
          upcoming: LessonTime.upcoming(cubit.scheduleList, now),
          loading: !_schedulesLoaded,
          // One fewer on short phones, so all four ways in stay on screen.
          laterCount: MediaQuery.sizeOf(context).height < 800 ? 2 : 3,
          onTap: () {
            navigateTo(context, const ScheduleScreen());
            cubit.getSchedules();
          },
        ),
        const SizedBox(height: 12),
        StudentsTile(
          students: cubit.studentList.reversed.toList(),
          onTap: () {
            navigateTo(context, StudentScreen());
            cubit.getStudents();
          },
        ),
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 176),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: HomeTile(
                    title: 'Notes',
                    detail: notes == 0
                        ? 'Write things down'
                        : countOf(notes, 'note'),
                    preview:
                        LatestNotePreview(note: cubit.notesList.lastOrNull),
                    onTap: () {
                      navigateTo(context, const NotesScreen());
                      cubit.getNotes();
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: HomeTile(
                    title: 'Files',
                    detail: 'PDFs and images',
                    preview: const FileTypesPreview(),
                    onTap: () => navigateTo(context, const FilesScreen()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
