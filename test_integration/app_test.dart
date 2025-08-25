import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_tests/main.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Given app is ran When clicking fab Then Greta is 25 years old', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));

    // Wait some time to see the testing happening
    await Future.delayed(Duration(seconds: 3));

    // Verifica o texto inicial
    expect(find.text('Greta age 24'), findsOneWidget);

    // Clica no FloatingActionButton
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();

    // Verifica se o texto mudou para 'Greta age 25'
    expect(find.text('Greta age 25'), findsOneWidget);
  });
}