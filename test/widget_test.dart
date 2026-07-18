import 'package:atten_app/app.dart';
import 'package:atten_app/config/provider_setup.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app shows splash branding', (WidgetTester tester) async {
    await tester.pumpWidget(buildAppProviders(const AttendanceApp()));

    expect(find.text('Employee Attendance'), findsOneWidget);
    expect(find.text('Preparing workspace...'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 2));
  });
}
