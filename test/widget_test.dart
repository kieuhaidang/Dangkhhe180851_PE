import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:user_manager_exam_standard/main.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('User Manager app renders the user list screen',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(child: UserManagerApp()),
    );
    await tester.pumpAndSettle();

    expect(find.text('User Manager'), findsOneWidget);
    expect(find.byKey(const Key('user_list')), findsOneWidget);
  });
}
