import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Ajusta esta línea según el nombre REAL de tu proyecto en pubspec.yaml
import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // El contador empieza en 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap al botón (+)
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Ahora debe mostrar 1
    expect(find.text('1'), findsOneWidget);
    expect(find.text('0'), findsNothing);
  });
}
