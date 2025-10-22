import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tstore/routes/app_routes.dart';
import 'package:tstore/utils/constants/colors.dart';
import 'package:tstore/utils/constants/text_strings.dart';
import 'package:tstore/utils/theme/theme.dart';
import 'bindings/general_bindings.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: TTexts.appName,
      themeMode: ThemeMode.system,
      theme: TAppTheme.lightTheme,
      darkTheme: TAppTheme.darkTheme,
      initialBinding: GeneralBindings(),
      getPages: AppRoutes.pages,
      /// Show Loader or circular Progress Indicator meanwhile Authentication Repository is deciding to show relevant screen.
      home: const Scaffold(backgroundColor: TColors.primary, body: Center(child: CircularProgressIndicator(color: Colors.white))),
    );
  }
}