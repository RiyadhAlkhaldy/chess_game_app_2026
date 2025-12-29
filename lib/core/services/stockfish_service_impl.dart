import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:stockfish/stockfish.dart';
import '../error/failures.dart';
import 'stockfish_service.dart';

class StockfishServiceImpl implements StockfishService {
  late Stockfish _stockfish;
  final StreamController<String> _outputController = StreamController<String>.broadcast();

  @override
  Future<void> init() async {
    _stockfish = Stockfish();
    _stockfish.stdout.listen((line) {
      _outputController.add(line);
    });
    // Initialize engine
    _stockfish.stdin = 'uci';
    _stockfish.stdin = 'isready';
  }

  @override
  Future<void> dispose() async {
    _stockfish.dispose();
    await _outputController.close();
  }

  @override
  void setDifficulty(int level) {
    // Map level 1-8 to stockfish Skill Level (0-20)
    final skillLevel = ((level - 1) * 20 / 7).round();
    _stockfish.stdin = 'setoption name Skill Level value $skillLevel';
  }

  @override
  Future<Either<Failure, String>> getBestMove(String fen) async {
    final completer = Completer<Either<Failure, String>>();
    
    _stockfish.stdin = 'stop';
    _stockfish.stdin = 'position fen $fen';
    _stockfish.stdin = 'go depth 10'; // Basic depth for MVP

    late StreamSubscription subscription;
    subscription = engineOutput.listen((line) {
      if (line.startsWith('bestmove')) {
        final parts = line.split(' ');
        if (parts.length >= 2) {
          completer.complete(Right(parts[1]));
        } else {
          completer.complete(Left(GameFailure('Invalid engine output')));
        }
        subscription.cancel();
      }
    });

    return completer.future.timeout(
      const Duration(seconds: 10),
      onTimeout: () {
        subscription.cancel();
        return Left(GameFailure('Stockfish timeout'));
      },
    );
  }

  @override
  Stream<String> get engineOutput => _outputController.stream;
}
