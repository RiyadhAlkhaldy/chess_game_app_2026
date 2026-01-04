import 'package:dartz/dartz.dart';
import 'package:isar_community/isar.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/chess_game.dart';
import '../../domain/repositories/game_repository.dart';
import '../models/chess_game_model.dart';

class GameRepositoryImpl implements GameRepository {
  final Isar isar;

  GameRepositoryImpl(this.isar);

  @override
  Future<Either<Failure, ChessGame>> getActiveGame() async {
    try {
      final model = await isar.chessGameModels
          .where()
          .filter()
          .winnerIsNull()
          .sortByCreatedAtDesc()
          .findFirst();
      
      if (model == null) {
        return Left(CacheFailure('No active game found'));
      }
      return Right(model.toEntity(model.id.toString()));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveGame(ChessGame game) async {
    try {
      await isar.writeTxn(() async {
        await isar.chessGameModels.put(ChessGameModel.fromEntity(game));
      });
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGame(String id) async {
    try {
      final isarId = int.tryParse(id);
      if (isarId == null) return Left(CacheFailure('Invalid ID'));
      
      await isar.writeTxn(() async {
        await isar.chessGameModels.delete(isarId);
      });
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<ChessGame>>> getGameHistory() async {
    try {
      final models = await isar.chessGameModels
          .where()
          .sortByCreatedAtDesc()
          .findAll();
      return Right(models.map((m) => m.toEntity(m.id.toString())).toList());
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
