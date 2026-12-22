import 'dart:async';

import 'package:flutter/material.dart';
import 'package:mr_mm/cubit/cubit.dart';
import 'package:mr_mm/modules/authentication/Login_screen.dart';
import 'package:mr_mm/modules/home_screen.dart';
import 'package:mr_mm/shared/components.dart';
import 'package:mr_mm/shared/constant.dart';

class OpeningScreen extends StatefulWidget {
  const OpeningScreen({super.key});

  @override
  State<OpeningScreen> createState() => _OpeningScreenState();
}

class _OpeningScreenState extends State<OpeningScreen> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 50), () {
      if (mounted) setState(() => _visible = true);
    });
    Future.delayed(const Duration(seconds: 6)).then((value) async {
      if (!mounted) return;
      if (uId != null && uId != '') {
        await AppCubit.get(context).getUserData();
        if (mounted) navigateAndFinish(context, const HomeScreen());
      } else {
        navigateTo(context, LoginScreen());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: AnimatedOpacity(
            duration:
                still ? Duration.zero : const Duration(milliseconds: 600),
            curve: Curves.easeOut,
            opacity: _visible || still ? 1 : 0,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const BrandMark(size: 44),
                  const SizedBox(height: 12),
                  Text('Students, schedule, notes and files',
                      textAlign: TextAlign.center,
                      style: context.text.bodyMedium),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
