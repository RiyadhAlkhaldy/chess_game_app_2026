import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/features/game/presentation/widgets/move_history_widget.dart';

void main() {
  testWidgets('MoveHistoryWidget should display SAN moves', (WidgetTester tester) async {
    // Arrange
    const moves = ['e4', 'e5', 'Nf3', 'Nc6'];

    // Act
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: MoveHistoryWidget(moves: moves),
      ),
    ));

    // Assert
    expect(find.text('1. e4 e5'), findsOneWidget);
    expect(find.text('2. Nf3 Nc6'), findsOneWidget);
  });

  testWidgets('MoveHistoryWidget should handle odd number of moves', (WidgetTester tester) async {
    // Arrange
    const moves = ['e4', 'e5', 'Nf3'];

    // Act
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: MoveHistoryWidget(moves: moves),
      ),
    ));

    // Assert
    expect(find.text('1. e4 e5'), findsOneWidget);
    expect(find.text('2. Nf3'), findsOneWidget);
  });
}
