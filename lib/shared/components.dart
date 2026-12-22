import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

export 'app_colors.dart';
export 'app_theme.dart' show TabularFigures;
export 'app_widgets.dart';
export 'form_fields.dart';
export 'form_pages.dart';
export 'list_messages.dart';
export 'page_scaffold.dart';

void navigateTo(context, widget) => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
    );

void navigateAndFinish(context, widget) => Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => widget,
      ),
      (Route<dynamic> rout) => false,
    );

void showToast({
  required String text,
  required ToastStates state,
}) async =>
    Fluttertoast.showToast(
      msg: text,
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 5,
      backgroundColor: chooseToastColor(state),
      textColor: Colors.white,
      fontSize: 16.0,
    );

// enum
enum ToastStates { SUCCESS, ERROR, WARNING }

Color chooseToastColor(ToastStates state) {
  switch (state) {
    case ToastStates.SUCCESS:
      return const Color(0xFF1B7045);
    case ToastStates.ERROR:
      return const Color(0xFFB42318);
    case ToastStates.WARNING:
      return const Color(0xFF9C4A05);
  }
}
