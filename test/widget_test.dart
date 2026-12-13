import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:itravel/gemini_service.dart';
import 'package:itravel/screens/book/bookscreen.dart';

void main() {
  testWidgets('Booking screen renders the trip form', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BookingScreen()));

    expect(find.text('Booking'), findsOneWidget);
    expect(find.text("Let's start your trip"), findsOneWidget);
    expect(find.text('One-way'), findsOneWidget);
  });

  test('GeminiService uses a current model and needs a key at build time', () async {
    final service = GeminiService();

    expect(GeminiService.model, 'gemini-2.5-flash');
    // Tests run without --dart-define, so no key is compiled in.
    expect(service.isConfigured, isFalse);
    expect(() => service.generateResponse('hello'), throwsStateError);
  });
}
