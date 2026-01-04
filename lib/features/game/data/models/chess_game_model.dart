import 'package:isar_community/isar.dart';
import '../../domain/entities/chess_game.dart';
import '../../domain/entities/time_control.dart';

part 'chess_game_model.g.dart';

@collection
class ChessGameModel {
  Id id = Isar.autoIncrement;

  late String fen;
  late List<String> pgn;
  late int initialSeconds;
  late int incrementSeconds;
  late bool isWhiteTurn;
  String? winner;
  late int whiteTimeRemaining;
  late int blackTimeRemaining;
  late DateTime createdAt;

  ChessGameModel();

  factory ChessGameModel.fromEntity(ChessGame game) {
    return ChessGameModel()
      ..fen = game.fen
      ..pgn = game.pgn
      ..initialSeconds = game.timeControl.initialSeconds
      ..incrementSeconds = game.timeControl.incrementSeconds
      ..isWhiteTurn = game.isWhiteTurn
      ..winner = game.winner
      ..whiteTimeRemaining = game.whiteTimeRemaining
      ..blackTimeRemaining = game.blackTimeRemaining
      ..createdAt = DateTime.now();
  }

  ChessGame toEntity(String idStr) {
    return ChessGame(
      id: idStr,
      fen: fen,
      pgn: pgn,
      timeControl: TimeControl(
        initialSeconds: initialSeconds,
        incrementSeconds: incrementSeconds,
      ),
      isWhiteTurn: isWhiteTurn,
      winner: winner,
      whiteTimeRemaining: whiteTimeRemaining,
      blackTimeRemaining: blackTimeRemaining,
    );
  }
}
