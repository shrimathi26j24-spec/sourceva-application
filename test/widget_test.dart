import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:sourceva/main.dart';
import 'package:sourceva/screens/home_screen.dart';
import 'package:sourceva/utils/app_colors.dart';
import 'package:sourceva/utils/app_constants.dart';
import 'package:sourceva/utils/app_theme.dart';
import 'package:sourceva/widgets/sourceva_logo.dart';

void main() {
  test('configures Material 3 dark green, light green, and white theme', () {
    final light = AppTheme.lightTheme;

    expect(light.useMaterial3, isTrue);
    expect(light.colorScheme.primary, AppColors.darkGreen);
    expect(light.colorScheme.primaryContainer, AppColors.lightGreen);
    expect(light.colorScheme.surface, AppColors.white);
  });

  testWidgets('renders animated splash screen and navigates automatically', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SourcevaApp());

    expect(find.byType(SourcevaLogo), findsOneWidget);
    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text(AppConstants.appTagline), findsOneWidget);

    await tester.pump(AppConstants.splashDuration);
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Application Overview'), findsOneWidget);
  });

  testWidgets('renders Sourceva home screen on compact width', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text(AppConstants.packageName), findsOneWidget);
    expect(find.text('${AppConstants.appId}'), findsOneWidget);
    expect(find.text('Material 3 Theme'), findsOneWidget);
  });

  testWidgets('renders responsive grid on expanded width', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1024, 768);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: const HomeScreen(),
      ),
    );

    expect(find.text('Application Overview'), findsOneWidget);
    expect(find.text('Brand Theme Palette'), findsOneWidget);
  });
}
