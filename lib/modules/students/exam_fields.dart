import 'package:flutter/material.dart';
import 'package:mr_mm/shared/components.dart';

/// The fields shared by the add and update screens.
class ExamFields extends StatelessWidget {
  final TextEditingController exam;
  final TextEditingController degree;
  final TextEditingController maxDegree;

  const ExamFields({
    super.key,
    required this.exam,
    required this.degree,
    required this.maxDegree,
  });

  String? _checkDegree(String? value) {
    if (value == null || value.isEmpty) {
      return 'Student degree can\'t be empty';
    }
    final degree = double.tryParse(value) ?? 0.0;
    final max = double.tryParse(maxDegree.text) ?? 0.0;
    return degree > max ? 'Degree can\'t be greater than max degree' : null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Exam name',
          controller: exam,
          validator: (value) =>
              value!.isEmpty ? 'Exam can\'t be empty' : null,
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppTextField(
                label: 'Student degree',
                controller: degree,
                type: TextInputType.number,
                validator: _checkDegree,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: 'Max degree',
                controller: maxDegree,
                type: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'Max degree can\'t be empty' : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
