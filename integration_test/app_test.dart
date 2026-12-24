import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:hr_mini/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login, cari karyawan, logout', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).at(0),
      'admin@company.com',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'Admin123!');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('Karyawan'), findsOneWidget);
    final search = find.byType(TextField);
    await tester.enterText(search, 'Budi 10');
    await tester.pumpAndSettle();
    expect(find.text('Budi 10'), findsOneWidget);
    await tester.tap(find.byTooltip('Keluar'));
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('HR System'), findsOneWidget);
  });
}
