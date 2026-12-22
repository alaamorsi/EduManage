import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/authentication/reset_password/confirm_reset_password_screen.dart';
import 'package:mr_mm/modules/authentication/reset_password/send_reset_password_screen.dart';
import 'package:mr_mm/shared/components.dart';

class VerifyResetCodeScreen extends StatelessWidget {
  final codeController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  VerifyResetCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AuthenticationVerifyPasswordCodeSuccessState) {
          navigateTo(
              context, ConfirmResetPasswordScreen(code: codeController.text));
        }
      },
      builder: (context, state) {
        return AccountScaffold(
          formKey: formKey,
          onBack: () => navigateTo(context, SendResetPasswordScreen()),
          title: 'Forgot password',
          subtitle: 'Please enter the code that was sent to your email.',
          children: [
            AppTextField(
              label: 'Reset code',
              controller: codeController,
              validator: (value) {
                if (value!.isEmpty) return 'Can\'t be empty';
                if (state is AuthenticationVerifyPasswordCodeErrorState) {
                  return 'Incorrect code!';
                }
                return null;
              },
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Next',
              loading: state is AuthenticationVerifyPasswordCodeLoadingState,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  cubit.verifyPasswordResetCode(codeController.text);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
