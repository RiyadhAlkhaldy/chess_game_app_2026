import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/features/game/presentation/widgets/evaluation_bar.dart';
import 'package:chess_game_app/core/utils/evaluation_parser.dart';

void main() {
  testWidgets('EvaluationBar should display centipawn evaluation', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EvaluationBar(
          evaluation: EvaluationResult(score: 0.5, isMate: false),
        ),
      ),
    ));

    expect(find.text('+0.50'), findsOneWidget);
  });

  testWidgets('EvaluationBar should display mate evaluation', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EvaluationBar(
          evaluation: EvaluationResult(score: 2.0, isMate: true),
        ),
      ),
    ));

    expect(find.text('#M2'), findsOneWidget);
  });

  testWidgets('EvaluationBar should display negative evaluation', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EvaluationBar(
          evaluation: EvaluationResult(score: -1.25, isMate: false),
        ),
      ),
    ));

    expect(find.text('-1.25'), findsOneWidget);
  });
}
