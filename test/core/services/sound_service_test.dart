import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/core/services/sound_service.dart';
import 'package:dartchess/dartchess.dart' as dc;

void main() {
  group('SoundService', () {
    test('should identify move sound correctly', () {
      final chess = dc.Chess.fromSetup(dc.Setup.standard);
      final move = dc.NormalMove(from: dc.Square.e2, to: dc.Square.e4);
      
      final sound = SoundService.getSoundPath(move, chess);
      
      expect(sound, 'move.mp3');
    });

    test('should identify capture sound correctly', () {
      // Setup a capture position
      final setup = dc.Setup.parseFen('rnbqkbnr/ppp1pppp/8/3p4/4P3/8/PPPP1PPP/RNBQKBNR w KQkq - 0 2');
      final chess = dc.Chess.fromSetup(setup);
      final move = dc.NormalMove(from: dc.Square.e4, to: dc.Square.d5);
      
      final sound = SoundService.getSoundPath(move, chess);
      
      expect(sound, 'capture.mp3');
    });

    test('should identify check sound correctly', () {
      // Setup a check position
      final setup = dc.Setup.parseFen('rnbqkbnr/ppp2Qpp/2np4/4p3/2B1P3/8/PPPP1PPP/RNB1K1NR b KQkq - 0 4');
      final chess = dc.Chess.fromSetup(setup);
      // The move that resulted in this FEN was already played to get here, 
      // but we test logic based on the state after move.
      // Wait, getSoundPath should probably take the move AND the position BEFORE move.
      
      final prevSetup = dc.Setup.parseFen('rnbqkbnr/ppp2ppp/2np4/4p3/2B1P3/5Q2/PPPP1PPP/RNB1K1NR w KQkq - 0 4');
      final prevChess = dc.Chess.fromSetup(prevSetup);
      final move = dc.NormalMove(from: dc.Square.f3, to: dc.Square.f7);
      
      final sound = SoundService.getSoundPath(move, prevChess);
      
      expect(sound, 'check.mp3');
    });
  });
}
