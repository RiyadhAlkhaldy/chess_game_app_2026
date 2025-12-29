import 'package:dartz/dartz.dart';
import '../error/failures.dart';

abstract class StockfishService {
  Future<void> init();
  Future<void> dispose();
  void setDifficulty(int level);
  Future<Either<Failure, String>> getBestMove(String fen);
  Stream<String> get engineOutput;
}
