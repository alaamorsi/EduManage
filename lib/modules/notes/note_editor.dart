import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mr_mm/shared/components.dart';

/// The date saved with a note, such as "December 22".
String noteDate(DateTime now) =>
    '${DateFormat.MMMM().format(now)} ${now.day}';

/// The page shared by the add and update screens.
class NoteEditor extends StatelessWidget {
  final String pageTitle;
  final String saveTooltip;
  final GlobalKey<FormState> formKey;
  final TextEditingController title;
  final TextEditingController body;
  final bool loading;
  final VoidCallback onSave;
  final VoidCallback onBack;

  const NoteEditor({
    super.key,
    required this.pageTitle,
    required this.saveTooltip,
    required this.formKey,
    required this.title,
    required this.body,
    required this.loading,
    required this.onSave,
    required this.onBack,
  });

  static InputDecoration _plain(String hint, TextStyle style, Color hintColor) =>
      InputDecoration(
        hintText: hint,
        hintStyle: style.copyWith(color: hintColor),
        filled: false,
        contentPadding: const EdgeInsets.symmetric(vertical: 8),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
      );

  @override
  Widget build(BuildContext context) {
    final titleStyle = context.text.headlineSmall!;
    final bodyStyle = context.text.bodyLarge!.copyWith(fontSize: 17);
    final muted = context.colors.muted;
    return PageScaffold(
      title: pageTitle,
      onBack: onBack,
      actions: [
        Tooltip(
          message: saveTooltip,
          child: PrimaryButton(
            label: saveTooltip,
            loading: loading,
            onPressed: onSave,
            compact: true,
          ),
        ),
        const SizedBox(width: 16),
      ],
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: title,
                style: titleStyle,
                validator: (value) =>
                    value!.isEmpty ? 'Title can\'t be empty' : null,
                decoration: _plain('Title', titleStyle, muted),
              ),
              Text(noteDate(DateTime.now()),
                  style: context.text.labelSmall!.tabular),
              const SizedBox(height: 16),
              const Divider(),
              Expanded(
                child: TextFormField(
                  controller: body,
                  style: bodyStyle,
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  keyboardType: TextInputType.multiline,
                  validator: (value) =>
                      value!.isEmpty ? 'can\'t be empty' : null,
                  decoration: _plain('Start typing', bodyStyle, muted).copyWith(
                      contentPadding: const EdgeInsets.symmetric(vertical: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
