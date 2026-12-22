import 'package:flutter/material.dart';
import 'package:mr_mm/shared/app_colors.dart';

/// A label above its field, so the label stays visible while typing.
class _Labelled extends StatelessWidget {
  final String label;
  final Widget child;

  const _Labelled({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ExcludeSemantics(child: Text(label, style: context.text.labelMedium)),
        const SizedBox(height: 8),
        Semantics(label: label, child: child),
      ],
    );
  }
}

class AppTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hint;
  final bool obscure;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final TextInputType type;

  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.hint,
    this.obscure = false,
    this.validator,
    this.suffixIcon,
    this.type = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return _Labelled(
      label: label,
      child: TextFormField(
        controller: controller,
        obscureText: obscure,
        validator: validator,
        keyboardType: type,
        style: context.text.bodyLarge,
        decoration: InputDecoration(hintText: hint, suffixIcon: suffixIcon),
      ),
    );
  }
}

class AppDropdownField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final List<String> options;

  /// What to show for a stored value. The stored value itself never changes.
  final String Function(String value)? labelOf;

  const AppDropdownField({
    super.key,
    required this.label,
    required this.controller,
    required this.options,
    this.labelOf,
  });

  @override
  Widget build(BuildContext context) {
    // An empty controller starts on the first option.
    if (controller.text.isEmpty) controller.text = options.first;
    return _Labelled(
      label: label,
      // Follows the controller, which the screens clear after saving.
      child: ListenableBuilder(
        listenable: controller,
        builder: (context, _) => _field(context),
      ),
    );
  }

  Widget _field(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: controller.text.isEmpty ? options.first : controller.text,
      isExpanded: true,
      menuMaxHeight: 360,
      style: context.text.bodyLarge,
      dropdownColor: context.colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.control),
      icon: Icon(Icons.expand_more, color: context.colors.muted),
      decoration: const InputDecoration(
          contentPadding: EdgeInsets.fromLTRB(16, 13, 10, 13)),
      items: [
        for (final option in options)
          DropdownMenuItem(
            value: option,
            child: Text(labelOf?.call(option) ?? option,
                maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: (value) => controller.text = value ?? options.first,
    );
  }
}

/// The main action of a screen. Shows progress and ignores taps while busy.
class PrimaryButton extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback onPressed;

  /// Lower, for the app bar. The touch area stays 48 px high.
  final bool compact;

  const PrimaryButton({
    super.key,
    required this.label,
    this.loading = false,
    required this.onPressed,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: compact
          ? FilledButton.styleFrom(
              minimumSize: const Size(64, 40),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              tapTargetSize: MaterialTapTargetSize.padded,
            )
          : null,
      onPressed: loading ? null : onPressed,
      child: loading
          ? SizedBox.square(
              dimension: 22,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: context.colors.surface,
                semanticsLabel: label,
              ),
            )
          : Text(label, textAlign: TextAlign.center),
    );
  }
}
