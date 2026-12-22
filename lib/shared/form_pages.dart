import 'package:flutter/material.dart';
import 'package:mr_mm/shared/app_colors.dart';
import 'package:mr_mm/shared/app_widgets.dart';
import 'package:mr_mm/shared/form_fields.dart';
import 'package:mr_mm/shared/page_scaffold.dart';

/// Scrolling body of the add and update screens, ending in one main button.
class FormBody extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final String submitLabel;
  final bool loading;
  final VoidCallback onSubmit;

  const FormBody({
    super.key,
    required this.formKey,
    required this.children,
    required this.submitLabel,
    required this.loading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...children,
            const SizedBox(height: 32),
            PrimaryButton(
                label: submitLabel, loading: loading, onPressed: onSubmit),
          ],
        ),
      ),
    );
  }
}

/// Log in, sign up and reset password screens.
class AccountScaffold extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final VoidCallback? onBack;
  final String title;
  final String? subtitle;
  final List<Widget> children;

  const AccountScaffold({
    super.key,
    required this.formKey,
    this.onBack,
    required this.title,
    this.subtitle,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final form = Form(
      key: formKey,
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(24, onBack == null ? 28 : 8, 24, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (onBack == null) ...[
              const Align(
                  alignment: Alignment.centerLeft, child: BrandMark(size: 26)),
              const SizedBox(height: 56),
            ],
            Text(title, style: context.text.headlineMedium),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(subtitle!, style: context.text.bodyMedium),
            ],
            const SizedBox(height: 32),
            ...children,
          ],
        ),
      ),
    );
    if (onBack != null) {
      return PageScaffold(title: '', onBack: onBack!, body: form);
    }
    return Scaffold(body: SafeArea(child: PageWidth(child: form)));
  }
}
