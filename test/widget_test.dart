import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:omarmatthew/main.dart';

void main() {
  for (final width in [320.0, 768.0, 1280.0]) {
    testWidgets('Profile and links fit a $width pixel viewport', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(Size(width, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('Omar Matthew'), findsOneWidget);
      expect(find.textContaining('cross-platform apps'), findsOneWidget);
      for (final label in [
        'GitHub',
        'Stack Overflow',
        'LinkedIn',
        'Published Apps',
      ]) {
        final link = find.widgetWithText(TextButton, label);
        await tester.ensureVisible(link);
        expect(link.hitTestable(), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    });
  }
}
