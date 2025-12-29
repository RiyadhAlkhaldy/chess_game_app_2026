import 'package:dartchess/dartchess.dart' as dc;

class ChessUtils {
  static dc.Move? uciToMove(String uci) {
    if (uci.length < 4) return null;
    
    final fromStr = uci.substring(0, 2);
    final toStr = uci.substring(2, 4);
    
    final from = _squareFromName(fromStr);
    final to = _squareFromName(toStr);
    
    if (from == null || to == null) return null;
    
    dc.Role? promotion;
    if (uci.length == 5) {
      promotion = _charToRole(uci[4]);
    }
    
    return dc.NormalMove(from: from, to: to, promotion: promotion);
  }

  static dc.Square? _squareFromName(String name) {
    try {
      return dc.Square.values.firstWhere((s) => s.name == name);
    } catch (_) {
      return null;
    }
  }

  static dc.Role? _charToRole(String char) {
    switch (char.toLowerCase()) {
      case 'q': return dc.Role.queen;
      case 'r': return dc.Role.rook;
      case 'b': return dc.Role.bishop;
      case 'n': return dc.Role.knight;
      default: return null;
    }
  }
}