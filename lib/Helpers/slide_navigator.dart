import 'package:flutter/material.dart';

class SlideNavigator {

  static void next(
      BuildContext context,
      Widget nextScreen, {
        bool replace = false,
        Duration duration = const Duration(milliseconds: 600),
      }) {
    final route = PageRouteBuilder(
      transitionDuration: duration,
      pageBuilder: (context, animation, secondaryAnimation) => nextScreen,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOut));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );

    replace ? Navigator.pushReplacement(context, route) : Navigator.push(context, route);
  }


  static void back(
      BuildContext context, {
        Duration duration = const Duration(milliseconds: 700),
      }) {
    Navigator.of(context).pop();
  }
}
