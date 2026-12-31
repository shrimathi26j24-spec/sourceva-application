import 'package:flutter/material.dart';

import 'package:sourceva/screens/splash_screen.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SourcevaApp());
}

class SourcevaApp extends StatelessWidget {
  const SourcevaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
