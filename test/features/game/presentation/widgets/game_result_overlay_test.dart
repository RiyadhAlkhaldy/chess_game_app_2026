import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/features/game/presentation/widgets/game_result_overlay.dart';

void main() {
  testWidgets('GameResultOverlay should display the winner and a reset button', (WidgetTester tester) async {
    // Arrange
    bool resetCalled = false;
    bool copyCalled = false;

    // Act
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: GameResultOverlay(
          winner: 'White',
          onReset: () => resetCalled = true,
          onCopyPgn: () => copyCalled = true,
        ),
      ),
    ));

    // Assert
    expect(find.text('Game Over'), findsOneWidget);
    expect(find.text('White wins!'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'New Game'), findsOneWidget);
    expect(find.widgetWithText(TextButton, 'Copy PGN'), findsOneWidget);

    // Act: Tap reset
    await tester.tap(find.text('New Game'));
    expect(resetCalled, true);

    // Act: Tap copy
    await tester.tap(find.text('Copy PGN'));
    expect(copyCalled, true);
  });

  testWidgets('GameResultOverlay should display draw message', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: GameResultOverlay(
          winner: 'draw',
          onReset: () {},
          onCopyPgn: () {},
        ),
      ),
    ));

    expect(find.text('It\'s a draw!'), findsOneWidget);
  });
}
