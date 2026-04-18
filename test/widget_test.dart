// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:exercicio/app/exercicios_app.dart';

void main() {
  testWidgets('renders the exercises home page', (WidgetTester tester) async {
    await tester.pumpWidget(const ExerciciosApp());

    expect(find.text('Exercicios Flutter'), findsOneWidget);
    expect(find.text('1. Compras'), findsOneWidget);
    expect(find.text('10. Catalogo'), findsOneWidget);
  });
}
