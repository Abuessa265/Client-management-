// ignore_for_file: unused_local_variable

import 'dart:developer';
import 'dart:isolate';
import 'dart:ui';
import 'package:auto_animated/auto_animated.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:provider/provider.dart';
import 'package:thibaudbdx_flutter/assets_helper/app_colors.dart';
import 'package:thibaudbdx_flutter/common_widgets/tanslation_service.dart';
import 'package:thibaudbdx_flutter/constants/update_customer.dart';
import 'package:thibaudbdx_flutter/helpers/helper_methods.dart';
import '/helpers/all_routes.dart';
import 'package:thibaudbdx_flutter/loading.dart';
import 'helpers/di.dart';
import 'helpers/navigation_service.dart';
import 'helpers/register_provider.dart';
import 'networks/dio/dio.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
        apiKey: "AIzaSyAjGRPXJy_VaJkn8t7LkX4sJsC24NEv-t4",
        appId: "1:681918702847:android:447f4e2f95eae1338218ca",
        messagingSenderId: "12345678",
        projectId: "winecrm-bd1d9",
        storageBucket: "winecrm-bd1d9.firebasestorage.app"),
  );
  await GetStorage.init();
  diSetup();
  DioSingleton.instance.create();
  await TranslationService.init();

  FirebaseMessaging messaging = FirebaseMessaging.instance;
  void getToken() async {
    String? token = await messaging.getToken();
    await appData.write('fcmToken', token);
    log('FCM Token: $token');
  }

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await FlutterDownloader.initialize(
      debug: true // optional: set to false to disable printing logs to console
      );
  FlutterDownloader.registerCallback(downloadCallback);

  final ReceivePort _port = ReceivePort();
  IsolateNameServer.registerPortWithName(
      _port.sendPort, 'downloader_send_port');
  _port.listen((dynamic data) {
    String id = data[0];
    int status = data[1];
    int progress = data[2];

    if (status == DownloadTaskStatus.complete.index) {
      print('Download task $id completed. Opening file...');
      FlutterDownloader.open(taskId: id).then((success) {
        if (!success) {
          print('Failed to open downloaded file.');
        }
      });
    }
  });

  getToken();
  // initiInternetChecker();
  DioSingleton.instance.create();
  DioSingleton.instance.update(appData.read(kKeyAccessToken));

  runApp(const MyApp()
      // DevicePreview(
      //   enabled: true, // Set to false to disable device preview
      //   builder: (context) => const MyApp(), // Your app widget
      // ),
      );
}

@pragma('vm:entry-point')
void downloadCallback(String id, int status, int progress) {
  final SendPort? send =
      IsolateNameServer.lookupPortByName('downloader_send_port');
  if (send != null) {
    send.send([id, status, progress]);
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // rotation();
    // setInitValue();
    return MultiProvider(
      providers: providers,
      child: AnimateIfVisibleWrapper(
        showItemInterval: const Duration(milliseconds: 150),
        child: PopScope(
          canPop: false,
          // ignore: deprecated_member_use
          onPopInvoked: (bool didPop) async {
            //showMaterialDialog(context);
          },
          child: LayoutBuilder(
            builder: (context, constraints) {
              return const UtillScreenMobile();
            },
          ),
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
      designSize: const Size(412, 827),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return PopScope(
          canPop: false,
          // ignore: deprecated_member_use
          onPopInvoked: (bool didPop) async {
            showMaterialDialog(context);
          },
          child: GetMaterialApp(
            showPerformanceOverlay: false,
            theme: ThemeData(
              primaryColor: AppColor.primary_color,
              scaffoldBackgroundColor: AppColor.cF2F3F8,

              // Button Theme
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary_color,
                  foregroundColor: AppColor.cFFFFFF,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              // TextField Theme
              inputDecorationTheme: InputDecorationTheme(
                filled: true,
                fillColor: AppColor.cF3F2FF, // background of text field
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: AppColor.cDFE1E7),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: AppColor.primary_color),
                ),
                hintStyle: TextStyle(color: AppColor.c848585),
              ),

              // Text Theme
              textTheme: const TextTheme(
                headlineLarge: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColor.c1B1B1D,
                ), // title
                titleMedium: TextStyle(
                  fontSize: 18,
                  color: AppColor.c1B1B1D,
                ), // subtitle
                bodyMedium: TextStyle(
                  fontSize: 16,
                  color: AppColor.c848585,
                ), // regular text
              ),
            ),
            debugShowCheckedModeBanner: false,
            translations: TranslationService(),
            locale: const Locale('fr', 'FR'),
            fallbackLocale: const Locale('en', 'US'),
            builder: (context, widget) {
              return MediaQuery(data: MediaQuery.of(context), child: widget!);
            },
            navigatorKey: NavigationService.navigatorKey,
            onGenerateRoute: RouteGenerator.generateRoute,
            home: Loading(),
          ),
        );
      },
    );
  }
}



//681918702847-kp29oerhufddgvpgkanc7u70onbq7gkf.apps.googleusercontent.com