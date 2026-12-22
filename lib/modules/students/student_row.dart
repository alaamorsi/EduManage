import 'package:flutter/material.dart';
import 'package:mr_mm/model/student_model.dart';
import 'package:mr_mm/shared/components.dart';

class StudentRow extends StatelessWidget {
  final StudentModel student;
  final VoidCallback onTap;

  const StudentRow({super.key, required this.student, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
        child: Row(
          children: [
            InitialsAvatar(name: student.name, stage: student.stage),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(student.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleMedium),
                  Text(student.stage, style: context.text.bodyMedium),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 22, color: context.colors.muted),
          ],
        ),
      ),
    );
  }
}

/// Avatar, name and stage on top of a student's own screens.
class StudentHeader extends StatelessWidget {
  final StudentModel student;

  const StudentHeader({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InitialsAvatar(name: student.name, stage: student.stage, size: 64),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(student.name, style: context.text.headlineSmall),
              const SizedBox(height: 2),
              Text(student.stage, style: context.text.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}
