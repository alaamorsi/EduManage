import 'package:flutter/material.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/shared/components.dart';

/// Password with the show and hide button of the log in and sign up screens.
class PasswordField extends StatelessWidget {
  final TextEditingController controller;
  final AppCubit cubit;
  final String? Function(String?) validator;

  const PasswordField({
    super.key,
    required this.controller,
    required this.cubit,
    required this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: 'Password',
      controller: controller,
      obscure: cubit.isPassword,
      validator: validator,
      suffixIcon: IconButton(
        tooltip: cubit.isPassword ? 'Show password' : 'Hide password',
        onPressed: cubit.changePasswordVisibility,
        icon: Icon(cubit.suffix),
      ),
    );
  }
}

/// A question with the link that answers it, such as "Sign up".
class AccountLink extends StatelessWidget {
  final String question;
  final String action;
  final VoidCallback onPressed;

  const AccountLink({
    super.key,
    required this.question,
    required this.action,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(question, style: context.text.bodyMedium),
        TextButton(onPressed: onPressed, child: Text(action)),
      ],
    );
  }
}
