// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:terminal_buses/main.dart';

void main() {
  testWidgets('Cocha Buss app starts with login screen', (
    WidgetTester tester,
  ) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CochaBussApp());

    // Verify that our app shows the login screen
    expect(find.text('Cocha Buss'), findsOneWidget);
    expect(find.text('Tu viaje comienza aquí'), findsOneWidget);
    expect(find.text('Correo electrónico'), findsOneWidget);
    expect(find.text('Contraseña'), findsOneWidget);
    expect(find.text('Iniciar Sesión'), findsOneWidget);
  });

  testWidgets('Login form validation works', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CochaBussApp());

    // Try to login without filling fields
    await tester.tap(find.text('Iniciar Sesión'));
    await tester.pump();

    // Should show validation errors
    expect(find.text('Este campo es requerido'), findsWidgets);
  });

  testWidgets('Register button is present', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CochaBussApp());

    // Verify that register button exists
    expect(find.text('Crear cuenta nueva'), findsOneWidget);
    expect(find.byType(OutlinedButton), findsOneWidget);
  });
}
