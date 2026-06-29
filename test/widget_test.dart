import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:form_details/dashboard/local_storage.dart';
import 'package:form_details/main.dart';
import 'package:hive/hive.dart';

void main() {
  setUpAll(() async {
    final tempDir = Directory.systemTemp.createTempSync('form_details_test_');
    Hive.init(tempDir.path);
    await Hive.openBox(LocalStorage.loginBoxName);
    await Hive.openBox(LocalStorage.pdfBoxName);
  });

  tearDownAll(() async {
    await Hive.close();
  });

  testWidgets('shows login form', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Teacher'), findsOneWidget);
    expect(find.text('Student'), findsOneWidget);
  });
}
