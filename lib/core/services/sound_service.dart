import 'package:audioplayers/audioplayers.dart';
import 'package:dartchess/dartchess.dart' as dc;

class SoundService {
  static final AudioPlayer _player = AudioPlayer();

  static String getSoundPath(dc.Move move, dc.Chess prevChess) {
    // 1. Is it a check/mate?
    final nextPosition = prevChess.play(move);
    if (nextPosition is dc.Chess) {
      if (nextPosition.isCheck) return 'check.mp3';
    }

    // 2. Is it a capture?
    final isCapture = prevChess.board.pieceAt(move.to) != null;
    // En passant
    final isEnPassant = move is dc.NormalMove && 
                        prevChess.board.roleAt(move.from) == dc.Role.pawn &&
                        move.to == prevChess.epSquare;
    
    if (isCapture || isEnPassant) return 'capture.mp3';

    // 3. Default move
    return 'move.mp3';
  }

  static Future<void> playMoveSound(dc.Move move, dc.Chess prevChess) async {
    try {
      final path = getSoundPath(move, prevChess);
      await _player.play(AssetSource('sounds/$path'));
    } catch (e) {
      // Ignore sound errors if assets are missing
    }
  }
}
