import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_displaymode/flutter_displaymode.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:auto_animated/auto_animated.dart';
import 'package:get_storage/get_storage.dart';
import 'package:ims_task/helpers/all_routes.dart';
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/helper_methods.dart';
import 'package:ims_task/helpers/language.dart';
import 'package:ims_task/helpers/navigation_service.dart';
import 'package:ims_task/helpers/register_provider.dart';
import 'package:ims_task/networks/dio/dio.dart';
import 'package:provider/provider.dart';
import 'loading_screen.dart';

Future<void> backgroundHandler(RemoteMessage message) async {}
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  diSetup();
  initiInternetChecker();
  DioSingleton.instance.create();

  try {
    await FlutterDisplayMode.setHighRefreshRate();
  } catch (e) {
    log('Error setting high refresh rate: $e');
  }

  runApp(const MyApp());
  // runApp(
  //   DevicePreview(
  //     enabled: !kReleaseMode,
  //     builder: (context) => const MyApp(),
  //   ),
  // );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    rotation();

    return SafeArea(
      top: false,
      child: MultiProvider(
        providers: providers,
        child: AnimateIfVisibleWrapper(
          showItemInterval: const Duration(milliseconds: 150),
          child: const UtillScreenMobile(),
        ),
      ),
    );
  }
}

class UtillScreenMobile extends StatelessWidget {
  const UtillScreenMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) async {
            if (!didPop) {
              showMaterialDialog(context);
            }
          },
          child: GetMaterialApp(
            showPerformanceOverlay: false,
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              scaffoldBackgroundColor: Color(0xFF17132F),
              appBarTheme: AppBarTheme(backgroundColor: Color(0xFF17132F)),
            ),
            translations: LocalString(),
            builder: (context, widget) {
              return MediaQuery(data: MediaQuery.of(context), child: widget!);
            },
            navigatorKey: NavigationService.navigatorKey,
            onGenerateRoute: RouteGenerator.generateRoute,
            home: const Loading(),
          ),
        );
      },
    );
  }
}
