import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/authentication/Login_screen.dart';
import 'package:mr_mm/shared/components.dart';

class SendResetPasswordScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  SendResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AuthenticationSendResetPasswordSuccessState) {
          showToast(text: 'Check box!', state: ToastStates.WARNING);
          navigateTo(context, LoginScreen());
        }
      },
      builder: (context, state) {
        return AccountScaffold(
          formKey: formKey,
          onBack: () => navigateTo(context, LoginScreen()),
          title: 'Forgot password',
          subtitle: 'Enter your email address and we will send you a reset code.',
          children: [
            AppTextField(
              label: 'Email',
              controller: emailController,
              type: TextInputType.emailAddress,
              validator: (value) => value!.isEmpty || value.length < 5
                  ? 'Invalid Email!'
                  : null,
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Send code',
              loading: state is AuthenticationSendResetPasswordLoadingState,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  cubit.sendPasswordResetEmail(emailController.text);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
