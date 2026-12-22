import 'package:flutter/material.dart';
import 'package:mr_mm/model/note_model.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/shared/components.dart';

/// Full-width way into the students, with the latest few as initials.
class StudentsTile extends StatelessWidget {
  /// Newest first. Empty until the list is loaded.
  final List<StudentModel> students;
  final VoidCallback onTap;

  const StudentsTile({super.key, required this.students, required this.onTap});

  static const double _size = 40;
  static const double _step = 33;

  @override
  Widget build(BuildContext context) {
    final shown = students.take(4).toList();
    return AppCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 18),
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: _TileText(
              title: 'Students',
              detail: students.isEmpty
                  ? 'Stages and exam results'
                  : countOf(students.length, 'student'),
            ),
          ),
          const SizedBox(width: 12),
          if (shown.isNotEmpty)
            SizedBox(
              width: _size + _step * (shown.length - 1),
              height: _size,
              child: Stack(
                children: [
                  for (var i = shown.length - 1; i >= 0; i--)
                    Positioned(
                      left: _step * i,
                      child: DecoratedBox(
                        position: DecorationPosition.foreground,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: context.colors.surface, width: 2),
                        ),
                        child: InitialsAvatar(
                          name: shown[i].name,
                          stage: shown[i].stage,
                          size: _size,
                        ),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Half-width way into notes and files. [preview] hints at what is inside.
class HomeTile extends StatelessWidget {
  final String title;
  final String detail;
  final Widget preview;
  final VoidCallback onTap;

  const HomeTile({
    super.key,
    required this.title,
    required this.detail,
    required this.preview,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 16, 18),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _TileText(title: title, detail: detail),
          const SizedBox(height: 18),
          preview,
        ],
      ),
    );
  }
}

/// The title of the latest note, or a plain icon when there is none.
class LatestNotePreview extends StatelessWidget {
  final NoteModel? note;

  const LatestNotePreview({super.key, required this.note});

  @override
  Widget build(BuildContext context) {
    final note = this.note;
    if (note == null) {
      return const Align(
        alignment: Alignment.centerLeft,
        child: IconBadge(icon: Icons.sticky_note_2_outlined, tone: 0),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: context.colors.paper,
        borderRadius: BorderRadius.circular(AppRadius.small),
      ),
      child: Text(note.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: context.text.labelMedium),
    );
  }
}

/// The two kinds of files the app keeps.
class FileTypesPreview extends StatelessWidget {
  const FileTypesPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        IconBadge(icon: Icons.picture_as_pdf_outlined, tone: 2),
        SizedBox(width: 8),
        IconBadge(icon: Icons.image_outlined, tone: 0),
      ],
    );
  }
}

class _TileText extends StatelessWidget {
  final String title;
  final String detail;

  const _TileText({required this.title, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.text.titleMedium),
        const SizedBox(height: 2),
        Text(detail, style: context.text.bodyMedium!.tabular),
      ],
    );
  }
}
