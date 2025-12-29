import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/core/utils/evaluation_parser.dart';

void main() {
  group('EvaluationParser', () {
    test('should parse centipawn evaluation', () {
      const line = 'info depth 10 seldepth 14 multipv 1 score cp 35 nodes 123456';
      final result = EvaluationParser.parse(line);
      expect(result?.score, 0.35);
      expect(result?.isMate, false);
    });

    test('should parse negative centipawn evaluation', () {
      const line = 'info depth 10 score cp -120 nodes 123456';
      final result = EvaluationParser.parse(line);
      expect(result?.score, -1.2);
      expect(result?.isMate, false);
    });

    test('should parse mate evaluation', () {
      const line = 'info depth 10 score mate 2 nodes 123456';
      final result = EvaluationParser.parse(line);
      expect(result?.score, 2.0);
      expect(result?.isMate, true);
    });

    test('should parse negative mate evaluation', () {
      const line = 'info depth 10 score mate -1 nodes 123456';
      final result = EvaluationParser.parse(line);
      expect(result?.score, -1.0);
      expect(result?.isMate, true);
    });

    test('should return null for non-evaluation lines', () {
      const line = 'bestmove e2e4 ponder e7e5';
      final result = EvaluationParser.parse(line);
      expect(result, null);
    });
  });
}