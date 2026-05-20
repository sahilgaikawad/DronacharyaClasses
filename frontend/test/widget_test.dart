import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:frontend/main.dart';

void main() {
  testWidgets('App loads splash screen test', (WidgetTester tester) async {
    // Hamari nayi app ko build aur trigger kar rahe hain
    await tester.pumpWidget(const DronacharyaApp());

    // Ab hum check kar rahe hain ki kya hamari splash screen ka 'GET STARTED' text screen par aaya ya nahi
    expect(find.text('GET STARTED'), findsOneWidget);
  });
}
