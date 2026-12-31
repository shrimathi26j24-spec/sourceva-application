import 'package:flutter_test/flutter_test.dart';

import 'package:sourceva/main.dart';
import 'package:sourceva/utils/app_constants.dart';

void main() {
  testWidgets('renders Sourceva setup screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SourcevaApp());

    expect(find.text(AppConstants.appName), findsWidgets);
    expect(find.text(AppConstants.packageName), findsOneWidget);
    expect(find.text('${AppConstants.appId}'), findsOneWidget);
  });
}
