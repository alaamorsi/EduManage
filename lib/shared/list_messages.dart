import 'package:flutter/material.dart';
import 'package:mr_mm/shared/app_colors.dart';

class LoadingMessage extends StatelessWidget {
  const LoadingMessage({super.key});

  @override
  Widget build(BuildContext context) => const Center(
        child: SizedBox.square(
          dimension: 28,
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      );
}

/// Says that a list is empty and what to do about it.
class EmptyMessage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? hint;

  const EmptyMessage(
      {super.key, required this.icon, required this.title, this.hint});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 24, 32, 96),
        child: Column(
          children: [
            Icon(icon, size: 36, color: context.colors.muted),
            const SizedBox(height: 16),
            Text(title,
                textAlign: TextAlign.center, style: context.text.titleMedium),
            if (hint != null) ...[
              const SizedBox(height: 4),
              Text(hint!,
                  textAlign: TextAlign.center, style: context.text.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }
}
