import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/core/utils/pgn_utils.dart';
import 'package:dartchess/dartchess.dart';

void main() {
  group('PgnUtils', () {
    test('should generate a simple PGN for a standard opening', () {
      // Arrange
      final moves = [
        const NormalMove(from: Square.e2, to: Square.e4), // 1. e4
        const NormalMove(from: Square.e7, to: Square.e5), // 1... e5
        const NormalMove(from: Square.g1, to: Square.f3), // 2. Nf3
      ];

      // Act
      final pgn = PgnUtils.generatePgn(moves);

      // Assert
      expect(pgn, contains('1. e4 e5 2. Nf3'));
    });

    test('should handle empty moves list', () {
      final pgn = PgnUtils.generatePgn([]);
      expect(pgn, '');
    });
  });
}
