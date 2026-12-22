import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/authentication/Login_screen.dart';
import 'package:mr_mm/modules/authentication/reset_password/verify_reset_code_screen.dart';
import 'package:mr_mm/shared/components.dart';

class ConfirmResetPasswordScreen extends StatelessWidget {
  final newPasswordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  final String code;

  ConfirmResetPasswordScreen({super.key, required this.code});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AuthenticationConfirmPasswordResetSuccessState) {
          navigateTo(context, LoginScreen());
        }
      },
      builder: (context, state) {
        return AccountScaffold(
          formKey: formKey,
          onBack: () => navigateTo(context, VerifyResetCodeScreen()),
          title: 'Forgot password',
          subtitle: 'Please enter your new password.',
          children: [
            AppTextField(
              label: 'New password',
              controller: newPasswordController,
              validator: (value) => value!.isEmpty || value.length < 5
                  ? 'Invalid Password!'
                  : null,
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Confirm',
              loading: state is AuthenticationConfirmPasswordResetLoadingState,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  cubit.confirmPasswordReset(code, newPasswordController.text);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
