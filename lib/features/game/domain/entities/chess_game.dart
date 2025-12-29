import 'package:equatable/equatable.dart';
import 'time_control.dart';

class ChessGame extends Equatable {
  final String id;
  final String fen;
  final List<String> pgn;
  final TimeControl timeControl;
  final bool isWhiteTurn;
  final String? winner; // 'white', 'black', 'draw'
  final int whiteTimeRemaining;
  final int blackTimeRemaining;

  const ChessGame({
    required this.id,
    required this.fen,
    required this.pgn,
    required this.timeControl,
    required this.isWhiteTurn,
    this.winner,
    required this.whiteTimeRemaining,
    required this.blackTimeRemaining,
  });

  @override
  List<Object?> get props => [
        id,
        fen,
        pgn,
        timeControl,
        isWhiteTurn,
        winner,
        whiteTimeRemaining,
        blackTimeRemaining,
      ];

  ChessGame copyWith({
    String? fen,
    List<String>? pgn,
    bool? isWhiteTurn,
    String? winner,
    int? whiteTimeRemaining,
    int? blackTimeRemaining,
  }) {
    return ChessGame(
      id: id,
      fen: fen ?? this.fen,
      pgn: pgn ?? this.pgn,
      timeControl: timeControl,
      isWhiteTurn: isWhiteTurn ?? this.isWhiteTurn,
      winner: winner ?? this.winner,
      whiteTimeRemaining: whiteTimeRemaining ?? this.whiteTimeRemaining,
      blackTimeRemaining: blackTimeRemaining ?? this.blackTimeRemaining,
    );
  }
}
