import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AspectRatio in IntrinsicHeight Test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Container(color: Colors.red, child: const Text("A\nB\nC")),
                  ),
                  AspectRatio(
                    aspectRatio: 1.0,
                    child: Container(color: Colors.blue),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.byType(IntrinsicHeight), findsOneWidget);
  });
}
