import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/modules/authentication/password_field.dart';
import 'package:mr_mm/modules/authentication/reset_password/send_reset_password_screen.dart';
import 'package:mr_mm/modules/authentication/signup_screen.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/shared/cache_helper.dart';
import 'package:mr_mm/shared/components.dart';

class LoginScreen extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  LoginScreen({super.key});

  void _onState(BuildContext context, AppStates state) {
    if (state is AuthenticationLoginSuccessState) {
      CacheHelper.saveData(key: 'uId', value: state.uId)!.then((value) {
        showToast(text: 'Log in successfully!', state: ToastStates.SUCCESS);
        if (context.mounted) navigateAndFinish(context, const HomeScreen());
      }).catchError((error) {
        showToast(text: 'Log in failed!', state: ToastStates.ERROR);
      });
    } else if (state is AuthenticationEmailNotVerifiedErrorState) {
      showToast(
          text: 'Please, verify your email!', state: ToastStates.WARNING);
    } else if (state is AuthenticationLoginErrorState) {
      showToast(
          text: state.error.contains('incorrect')
              ? 'Email or password incorrect!'
              : 'Something went wrong!',
          state: ToastStates.ERROR);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: _onState,
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        return AccountScaffold(
          formKey: formKey,
          title: 'Log in',
          subtitle: 'Use the email you signed up with.',
          children: [
            AppTextField(
              label: 'Email',
              controller: emailController,
              type: TextInputType.emailAddress,
              validator: (value) => value!.isEmpty || value.length < 5
                  ? 'Invalid Email!'
                  : null,
            ),
            const SizedBox(height: 20),
            PasswordField(
              controller: passwordController,
              cubit: cubit,
              validator: (value) => value!.isEmpty || value.length < 6
                  ? 'Invalid Password!'
                  : null,
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => navigateTo(context, SendResetPasswordScreen()),
                child: const Text('Forgot password?'),
              ),
            ),
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'Log in',
              loading: state is AuthenticationLoginLoadingState ||
                  state is AppGetUserDataLoadingState,
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  cubit.userLogin(
                      email: emailController.text,
                      password: passwordController.text);
                }
              },
            ),
            const SizedBox(height: 16),
            AccountLink(
              question: 'Don\'t have an account yet?',
              action: 'Sign up',
              onPressed: () => navigateTo(context, SignUpScreen()),
            ),
          ],
        );
      },
    );
  }
}
