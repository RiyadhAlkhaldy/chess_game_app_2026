import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/chess_game.dart';

abstract class GameRepository {
  Future<Either<Failure, ChessGame>> getActiveGame();
  Future<Either<Failure, void>> saveGame(ChessGame game);
  Future<Either<Failure, void>> deleteGame(String id);
  Future<Either<Failure, List<ChessGame>>> getGameHistory();
}
