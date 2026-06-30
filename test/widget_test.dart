import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flood_control_game/app.dart';

void main() {
  testWidgets('App builds and shows loading indicator', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
