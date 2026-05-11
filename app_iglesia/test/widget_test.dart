import 'package:app_iglesia/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('renders SHARAT onboarding and reaches final slide', (
    tester,
  ) async {
    await tester.pumpWidget(const SharatApp());

    expect(find.text('Bienvenido a SHARAT'), findsOneWidget);
    expect(find.text('Empezar Registro'), findsNothing);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Gestión que Conecta'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
    await tester.pumpAndSettle();
    expect(find.text('Nadie se queda atrás'), findsOneWidget);
    expect(find.text('Empezar Registro'), findsOneWidget);
  });
}
