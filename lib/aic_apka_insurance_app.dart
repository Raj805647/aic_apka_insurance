import 'package:base_module/base/interfaces_service/dialog_service.dart';
import 'package:base_module/base/interfaces_service/dialog_service_impl.dart';
import 'package:base_module/base/interfaces_service/navigation__service_impl.dart';
import 'package:base_module/base/interfaces_service/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_projects/routes/app_routes.dart';
import 'package:flutter_projects/routes/route_name.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'auth/views/splash/splash_screen.dart';
import 'binding.dart';
import 'package:get/get.dart';

class AicApkaInsuranceApp extends StatefulWidget {
  const AicApkaInsuranceApp({super.key});

  @override
  State<AicApkaInsuranceApp> createState() => _AicApkaInsurance();
}

class _AicApkaInsurance extends State<AicApkaInsuranceApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    _initApp();
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _setupSystemUI();
  }

  @override
  void dispose() {
    super.dispose();
    WidgetsBinding.instance.removeObserver(this);
  }

  /*  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Handle app lifecycle changes
    if (state == AppLifecycleState.resumed) {
      // App resumed logic
    }
  }*/

  Future<void> _initApp() async {
    Get.put<IDialogService>(DialogService(), permanent: true);
    Get.put<INavigationService>(NavigationService(), permanent: true);
  }

  void _setupSystemUI() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(360, 800),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => GetMaterialApp(
        initialRoute: RouteNames.splashScreen,
        initialBinding: SplashBinding(),
        getPages: AppRoutes.appRoutes,
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
        builder: (context, widget) {
          ScreenUtil.ensureScreenSize();
          return MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(1.0)),
            child: widget!,
          );
        },
      ),
    );
  }
}
