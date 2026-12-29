import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/features/auth/presentation/login_screen.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/helper_methods.dart';
import 'package:ims_task/networks/dio/dio.dart';

import 'welcome_screen.dart';

final class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadInitialData();
    });
  }

  Future<void> loadInitialData() async {
    log('Loading initial data...');

    try {
      // Initialize local storage
      await GetStorage.init();

      // Initialize internet checker
      initiInternetChecker();

      // Set high refresh rate
      try {
        await FlutterDisplayMode.setHighRefreshRate();
      } catch (e) {
        log('Display mode error: $e');
      }

      // Check login status
      if (appData.read(kKeyIsLoggedIn) ?? false) {
        final token = appData.read(kKeyAccessToken);

        if (token != null && token.toString().isNotEmpty) {
          DioSingleton.instance.update(token.toString());
        }
      }

      // Initialize app data
      await setInitValue();
    } catch (e, stackTrace) {
      log('Initialization Error: $e', stackTrace: stackTrace);
    }

    if (!mounted) return;

    setState(() {
      _isLoading = false;
    });

    log('Initialization completed.');
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const WelcomeScreen();
    }

    return const LoginScreen();
  }
}
