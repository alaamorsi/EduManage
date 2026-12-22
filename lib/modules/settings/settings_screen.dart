import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/cubit/states.dart';
import 'package:mr_mm/model/user_data_model.dart';
import 'package:mr_mm/modules/authentication/Login_screen.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/shared/components.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppStates>(
      listener: (context, state) {
        if (state is AuthenticationLogOutSuccessState) {
          navigateAndFinish(context, LoginScreen());
        }
      },
      builder: (context, state) {
        final cubit = AppCubit.get(context);
        final account = cubit.model;
        return PageScaffold(
          title: 'Settings',
          onBack: () => navigateAndFinish(context, const HomeScreen()),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              if (account != null) ...[
                AppCard(child: _Account(account: account)),
                const SizedBox(height: 12),
              ],
              AppCard(
                padding: EdgeInsets.zero,
                child: SwitchListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  secondary: const Icon(Icons.dark_mode_outlined),
                  title: Text('Dark mode', style: context.text.titleMedium),
                  value: cubit.isDark,
                  onChanged: cubit.changeMode,
                ),
              ),
              const SizedBox(height: 12),
              AppCard(
                padding: EdgeInsets.zero,
                child: _LogOutRow(
                  loading: state is AuthenticationLogOutLoadingState,
                  onTap: cubit.userLogOut,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Account extends StatelessWidget {
  final UserDataModel account;

  const _Account({required this.account});

  @override
  Widget build(BuildContext context) {
    final name = '${account.fName} ${account.lName}'.trim();
    return Row(
      children: [
        InitialsAvatar(name: name, stage: '', size: 52),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: context.text.titleMedium),
              Text(account.email, style: context.text.bodyMedium),
            ],
          ),
        ),
      ],
    );
  }
}

class _LogOutRow extends StatelessWidget {
  final bool loading;
  final VoidCallback onTap;

  const _LogOutRow({required this.loading, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final danger = context.colors.danger;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      onTap: onTap,
      leading: loading
          ? SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: danger),
            )
          : Icon(Icons.logout, color: danger),
      title: Text('Log out',
          style: context.text.titleMedium!.copyWith(color: danger)),
    );
  }
}
