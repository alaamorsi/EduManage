import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/authentication/Login_screen.dart';
import 'package:mr_mm/modules/authentication/password_field.dart';
import 'package:mr_mm/shared/components.dart';

class SignUpScreen extends StatelessWidget {
  final fNameController = TextEditingController();
  final lNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  SignUpScreen({super.key});

  static String? _checkEmail(String? value) {
    if (value!.isEmpty || value.length < 5) return 'Invalid Email!';
    if (value.contains(' ')) return 'Email can\'t contain space';
    return null;
  }

  static String? _checkPassword(String? value) {
    if (value!.isEmpty || value.length < 6) return 'Invalid Password!';
    if (value.contains(' ')) return 'Password can\'t contain space';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AuthenticationCreateUserSuccessState) {
          FirebaseAuth.instance.currentUser!.sendEmailVerification();
          showToast(
              text: 'Sign up successfully,\nCheck box!',
              state: ToastStates.SUCCESS);
          navigateAndFinish(context, LoginScreen());
        }
      },
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        return AccountScaffold(
          formKey: formKey,
          title: 'Sign up',
          subtitle: 'We send a link to your email to verify it.',
          children: [
            AppTextField(
              label: 'First name',
              controller: fNameController,
              validator: (value) =>
                  value!.isEmpty ? 'First name can\'t be empty!' : null,
            ),
            const SizedBox(height: 20),
            AppTextField(
              label: 'Last name',
              controller: lNameController,
              validator: (value) =>
                  value!.isEmpty ? 'Last name can\'t be empty!' : null,
            ),
            const SizedBox(height: 20),
            AppTextField(
              label: 'Email',
              controller: emailController,
              type: TextInputType.emailAddress,
              validator: _checkEmail,
            ),
            const SizedBox(height: 20),
            PasswordField(
              controller: passwordController,
              cubit: cubit,
              validator: _checkPassword,
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'Sign up',
              loading: state is AuthenticationSignUpLoadingState ||
                  state is AppGetUserDataLoadingState,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  cubit.userRegister(
                      fName: fNameController.text,
                      lName: lNameController.text,
                      email: emailController.text,
                      password: passwordController.text);
                }
              },
            ),
            const SizedBox(height: 16),
            AccountLink(
              question: 'Already have an account?',
              action: 'Log in',
              onPressed: () => navigateTo(context, LoginScreen()),
            ),
          ],
        );
      },
    );
  }
}
