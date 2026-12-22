import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mr_mm/shared/components.dart';

/// The fields shared by the add and update screens.
class ScheduleFields extends StatelessWidget {
  final TextEditingController subject;
  final TextEditingController month;
  final TextEditingController day;
  final TextEditingController hour;
  final TextEditingController minute;
  final TextEditingController type;

  const ScheduleFields({
    super.key,
    required this.subject,
    required this.month,
    required this.day,
    required this.hour,
    required this.minute,
    required this.type,
  });

  static List<String> _upTo(int last) =>
      [for (var i = 1; i <= last; i++) '$i'];

  static String? _checkMinute(String? value) {
    if (value!.isEmpty) return 'Minute can\'t be empty!';
    if (value.contains('.')) return 'Invalid value';
    if (int.parse(value) < 0 || int.parse(value) > 59) {
      return 'Invalid, must between 0-59';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(
          label: 'Subject',
          controller: subject,
          validator: (value) =>
              value!.isEmpty ? 'Subject can\'t be empty!' : null,
        ),
        const SizedBox(height: 32),
        Text('Date', style: context.text.titleMedium),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: AppDropdownField(
                  label: 'Day', controller: day, options: _upTo(31)),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 3,
              child: AppDropdownField(
                label: 'Month',
                controller: month,
                options: _upTo(12),
                labelOf: (value) =>
                    DateFormat.MMMM().format(DateTime(2024, int.parse(value))),
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Text('Time', style: context.text.titleMedium),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AppDropdownField(
                  label: 'Hour', controller: hour, options: _upTo(12)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppTextField(
                label: 'Minute',
                hint: '0–59',
                controller: minute,
                type: TextInputType.number,
                validator: _checkMinute,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AppDropdownField(
                  label: 'am / pm',
                  controller: type,
                  options: const ['am', 'pm']),
            ),
          ],
        ),
      ],
    );
  }
}
