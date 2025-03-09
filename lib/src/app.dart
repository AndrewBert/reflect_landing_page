import 'package:flutter/material.dart';

import 'settings/settings_controller.dart';
import 'landing_page/landing_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({
    Key? key,
    required this.settingsController,
  }) : super(key: key);

  final SettingsController settingsController;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: settingsController,
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.blue,
            fontFamily: 'Poppins',
          ),
          darkTheme: ThemeData.dark(),
          themeMode: settingsController.themeMode,
          home: const LandingPage(),
        );
      },
    );
  }
}
