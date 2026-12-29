import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:ims_task/features/auth/presentation/forgot_password_screen.dart';
import 'package:ims_task/features/auth/presentation/login_screen.dart';
import 'package:ims_task/features/auth/presentation/otp_screen.dart';
import 'package:ims_task/features/auth/presentation/register_screen.dart';
import 'package:ims_task/features/auth/presentation/reset_password_screen.dart';
import 'package:ims_task/navigation_bar.dart';

final class Routes {
  static final Routes _routes = Routes._internal();
  Routes._internal();
  static Routes get instance => _routes;

  static const String navigationBar = '/NavigationBar';
  static const String loginScreen = '/LoginScreen';
  static const String registerScreen = '/RegisterScreen';
  static const String forgotPasswordScreen = '/ForgotPasswordScreen';
  static const String otpScreen = '/OtpScreen';
  static const String resetPasswordScreen = '/ResetPasswordScreen';
}

final class RouteGenerator {
  static final RouteGenerator _routeGenerator = RouteGenerator._internal();
  RouteGenerator._internal();
  static RouteGenerator get instance => _routeGenerator;

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // case Routes.loadingScreen:
      //   return Platform.isAndroid
      //       ? _FadedTransitionRoute(widget: const Loading(), settings: settings)
      //       : CupertinoPageRoute(builder: (context) => const Loading());

      case Routes.navigationBar:
        final args = settings.arguments as Map<String, dynamic>?;

        final pageNum = args?['pageNum'] as int? ?? 0;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: ScreenTitle(widget: NavigationBar(pageNum: pageNum)),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => NavigationBar(pageNum: pageNum),
              );

      case Routes.loginScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const LoginScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const LoginScreen());
      case Routes.registerScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const RegisterScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(builder: (context) => const RegisterScreen());
      case Routes.forgotPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ForgotPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ForgotPasswordScreen(),
              );
      case Routes.otpScreen:
        Map args = settings.arguments as Map;
        return Platform.isAndroid
            ? _FadedTransitionRoute(
          widget: OtpScreen(email: args['email'] ?? ''),
          settings: settings,
        ):CupertinoPageRoute(
                builder: (context) => OtpScreen(email: args['email'] ?? ''),
              );
      case Routes.resetPasswordScreen:
        return Platform.isAndroid
            ? _FadedTransitionRoute(
                widget: const ResetPasswordScreen(),
                settings: settings,
              )
            : CupertinoPageRoute(
                builder: (context) => const ResetPasswordScreen(),
              );
      default:
        return null;
    }
  }
}

//  weenAnimationBuilder(
//   child: Widget,
//   tween: Tween<double>(begin: 0, end: 1),
//   duration: Duration(milliseconds: 1000),
//   curve: Curves.bounceIn,
//   builder: (BuildContext context, double _val, Widget child) {
//     return Opacity(
//       opacity: _val,
//       child: Padding(
//         padding: EdgeInsets.only(top: _val * 50),
//         child: child
//       ),
//     );
//   },
// );

class _FadedTransitionRoute extends PageRouteBuilder {
  final Widget widget;
  @override
  final RouteSettings settings;

  _FadedTransitionRoute({required this.widget, required this.settings})
    : super(
        settings: settings,
        reverseTransitionDuration: const Duration(milliseconds: 1),
        pageBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
            ) {
              return widget;
            },
        transitionDuration: const Duration(milliseconds: 1),
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) {
              return FadeTransition(
                opacity: CurvedAnimation(parent: animation, curve: Curves.ease),
                child: child,
              );
            },
      );
}

class ScreenTitle extends StatelessWidget {
  final Widget widget;

  const ScreenTitle({super.key, required this.widget});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: .5, end: 1),
      duration: const Duration(milliseconds: 500),
      curve: Curves.bounceIn,
      builder: (context, value, child) {
        return Opacity(opacity: value, child: child);
      },
      child: widget,
    );
  }
}
