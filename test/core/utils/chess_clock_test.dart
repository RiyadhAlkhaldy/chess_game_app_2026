import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/core/utils/chess_clock.dart';

void main() {
  group('ChessClock', () {
    test('should decrement time for active player', () {
      final clock = ChessClock(
        whiteSeconds: 600,
        blackSeconds: 600,
        isWhiteTurn: true,
      );

      clock.tick();

      expect(clock.whiteSeconds, 599);
      expect(clock.blackSeconds, 600);
    });

    test('should handle increment after move', () {
      final clock = ChessClock(
        whiteSeconds: 600,
        blackSeconds: 600,
        isWhiteTurn: true,
        increment: 5,
      );

      clock.applyMove(true); // White moved

      expect(clock.whiteSeconds, 605);
    });
  });
}
