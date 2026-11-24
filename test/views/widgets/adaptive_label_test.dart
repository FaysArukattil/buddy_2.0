import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/views/widgets/adaptive_label.dart';

void main() {
  group('AdaptiveLabel Unit Tests', () {
    testWidgets('Rung 1: Renders full text on 1 line when space is ample', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 300,
              height: 50,
              child: AdaptiveLabel(
                text: 'Hello World',
                shortText: 'Hello',
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      );

      final textFinder = find.byType(Text);
      expect(textFinder, findsOneWidget);
      final textWidget = tester.widget<Text>(textFinder);
      expect(textWidget.data, 'Hello World');
      expect(textWidget.maxLines, 1);
    });

    testWidgets('Rung 2: Wraps full text to 2 lines when 1 line overflows', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 80,
              height: 60,
              child: AdaptiveLabel(
                text: 'Two Words',
                maxLines: 2,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      );

      final textFinder = find.byType(Text);
      expect(textFinder, findsOneWidget);
      final textWidget = tester.widget<Text>(textFinder);
      expect(textWidget.data, 'Two Words');
      expect(textWidget.maxLines, 2);
    });

    testWidgets('Rung 3: Falls back to shortText on 1 line if full text cannot fit on 1 line and maxLines=1', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 60,
              height: 30,
              child: AdaptiveLabel(
                text: 'To Receive',
                shortText: 'Receive',
                maxLines: 1,
                style: TextStyle(fontSize: 14),
              ),
            ),
          ),
        ),
      );

      final textFinder = find.byType(Text);
      expect(textFinder, findsOneWidget);
      final textWidget = tester.widget<Text>(textFinder);
      expect(textWidget.data, 'Receive');
    });

    testWidgets('Rung 5: Shrinks toward floor without exceeding minimum', (tester) async {
      const designSize = 14.0;
      final expectedFloor = 14.0 * 0.8; // 11.2

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: SizedBox(
              width: 50,
              height: 40,
              child: AdaptiveLabel(
                text: 'VeryLongWordThatNeedsShrink',
                maxLines: 2,
                style: TextStyle(fontSize: designSize),
              ),
            ),
          ),
        ),
      );

      final textFinder = find.byType(Text);
      expect(textFinder, findsOneWidget);
      final textWidget = tester.widget<Text>(textFinder);
      expect(textWidget.style?.fontSize, greaterThanOrEqualTo(expectedFloor));
    });
  });
}
