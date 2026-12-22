import 'package:flutter/material.dart';
import 'package:mr_mm/model/note_model.dart';
import 'package:mr_mm/shared/components.dart';

class NoteCard extends StatelessWidget {
  final NoteModel note;
  final VoidCallback onTap;

  const NoteCard({super.key, required this.note, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(note.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.text.titleMedium),
          const SizedBox(height: 4),
          Text(note.body,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodyLarge),
          const SizedBox(height: 10),
          Text(note.time, style: context.text.labelSmall!.tabular),
        ],
      ),
    );
  }
}
