import 'package:dartchess/dartchess.dart';

class PgnUtils {
  static String generatePgn(List<Move> moves) {
    if (moves.isEmpty) return '';
    
    final chess = Chess.fromSetup(Setup.standard);
    final buffer = StringBuffer();
    
    var currentPosition = chess as Position;
    for (var i = 0; i < moves.length; i++) {
      if (i % 2 == 0) {
        buffer.write('${(i / 2).floor() + 1}. ');
      }
      
      final san = currentPosition.toSan(moves[i]);
      buffer.write('$san ');
      
      currentPosition = currentPosition.play(moves[i]);
    }
    
    return buffer.toString().trim();
  }
}