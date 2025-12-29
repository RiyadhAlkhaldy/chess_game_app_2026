import 'package:dartchess/dartchess.dart';

void main() {
  final setup = Setup.standard;
  final board = setup.board;
  final piece = board.pieceAt(Square.e2);
  final role = board.roleAt(Square.e2);
}
