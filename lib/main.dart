import 'package:brand_module_assignment/ui/utils/app_snack_bar/app_snack_bar.dart';
import 'package:brand_module_assignment/ui/utils/screen_routes/screen_routes.dart';
import 'package:brand_module_assignment/ui/utils/themes/my_app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import "package:flutter/foundation.dart" show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "dart:io" show Platform;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_builder/responsive_builder.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //global breakpoints for all the responsive builder and screentypelayout.builder in project
  ResponsiveSizingConfig.instance.setCustomBreakpoints(
    const ScreenBreakpoints(desktop: 769, tablet: 600, watch: 240),
  );

  //disabling the landscape view for mobile devices only
  if (!kIsWeb && (Platform.isAndroid || Platform.isIOS)) {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (BuildContext context, SizingInformation sizingInformation) {
        final Size designSize;

        //different design sizes according to the devices
        if (sizingInformation.isMobile) {
          designSize = const Size(375, 812);
        } else if (sizingInformation.isTablet) {
          designSize = const Size(768, 1024);
        } else {
          designSize = const Size(1440, 1024);
        }
        return ScreenUtilInit(
          designSize: designSize,
          splitScreenMode: true,
          minTextAdapt: true,
          builder: (context, child) {
            return MaterialApp(
              //used for snack bar showing without need of context
              scaffoldMessengerKey: AppSnackBar.snackBarKey,
              navigatorKey: ScreenRoutes.navKey,

              theme: ThemeData(
                primaryColor: MyAppColor.primaryColor,
                scaffoldBackgroundColor: MyAppColor.backgroundColor,
              ),
              debugShowCheckedModeBanner: false,
              //named screen routes
              routes: ScreenRoutes.routes,
              initialRoute: "/",
            );
          },
        );
      },
    );
  }
}
