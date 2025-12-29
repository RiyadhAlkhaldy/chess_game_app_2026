import 'dart:async';
import 'package:get/get.dart';
import 'package:dartchess/dartchess.dart' as dc;
import '../../../../core/services/stockfish_service.dart';
import '../../../../core/services/sound_service.dart';
import '../../../../core/utils/chess_utils.dart';
import '../../../../core/utils/pgn_utils.dart';
import '../../../../core/utils/evaluation_parser.dart';
import '../../domain/entities/chess_game.dart';
import '../../domain/entities/time_control.dart';
import '../../domain/repositories/game_repository.dart';

class GameController extends GetxController {
  final StockfishService _stockfishService;
  final GameRepository _gameRepository;

  GameController(this._stockfishService, this._gameRepository);

  // Observable state
  final Rx<dc.Chess> chess = dc.Chess.fromSetup(dc.Setup.standard).obs;
  final RxList<String> sanMoves = <String>[].obs;
  final List<dc.Move> _moves = [];
  final Rx<TimeControl> timeControl = TimeControl.rapid.obs;
  final RxInt whiteTime = 600.obs;
  final RxInt blackTime = 600.obs;
  final RxBool isAiThinking = false.obs;
  final Rxn<EvaluationResult> evaluation = Rxn<EvaluationResult>();
  final RxnString winner = RxnString();

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    _loadActiveGame();
    _startTimer();
    
    // Listen for engine evaluations
    _stockfishService.engineOutput.listen((line) {
      final result = EvaluationParser.parse(line);
      if (result != null) {
        evaluation.value = result;
      }
    });
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  Future<void> _loadActiveGame() async {
    final result = await _gameRepository.getActiveGame();
    result.fold(
      (failure) => null, // No active game, start fresh
      (game) {
        chess.value = dc.Chess.fromSetup(dc.Setup.parseFen(game.fen));
        whiteTime.value = game.whiteTimeRemaining;
        blackTime.value = game.blackTimeRemaining;
        chess.refresh();
      },
    );
  }

  void onMove(dc.Move move) {
    if (winner.value != null) return;

    final san = chess.value.toSan(move);
    final prevChess = chess.value;
    final nextPosition = chess.value.play(move);
    
    if (nextPosition is dc.Chess) {
      SoundService.playMoveSound(move, prevChess);
      _moves.add(move);
      sanMoves.add(san);
      chess.value = nextPosition;
      evaluation.value = null; // Clear old eval
      chess.refresh();
      _saveCurrentGame();
    }

    if (chess.value.isCheckmate) {
      winner.value = chess.value.turn == dc.Side.white ? 'black' : 'white';
      _timer?.cancel();
      _saveCurrentGame();
    } else if (chess.value.isGameOver) {
      winner.value = 'draw';
      _timer?.cancel();
      _saveCurrentGame();
    } else {
      if (chess.value.turn == dc.Side.black) {
        _makeAiMove();
      }
    }
  }

  Future<void> _saveCurrentGame() async {
    final game = ChessGame(
      id: 'active', // For now
      fen: chess.value.fen,
      pgn: const [], // TODO: Generate PGN
      timeControl: timeControl.value,
      isWhiteTurn: chess.value.turn == dc.Side.white,
      winner: winner.value,
      whiteTimeRemaining: whiteTime.value,
      blackTimeRemaining: blackTime.value,
    );
    await _gameRepository.saveGame(game);
  }

  Future<void> _makeAiMove() async {
    isAiThinking.value = true;
    final result = await _stockfishService.getBestMove(chess.value.fen);
    isAiThinking.value = false;

    result.fold(
      (failure) => Get.snackbar('Error', failure.message),
      (moveStr) {
        final move = ChessUtils.uciToMove(moveStr);
        if (move != null) {
          onMove(move);
        }
      },
    );
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (winner.value != null) return;

      if (chess.value.turn == dc.Side.white) {
        if (whiteTime.value > 0) {
          whiteTime.value--;
        } else {
          winner.value = 'black';
          timer.cancel();
        }
      } else {
        if (blackTime.value > 0) {
          blackTime.value--;
        } else {
          winner.value = 'white';
          timer.cancel();
        }
      }
    });
  }

  void resetGame() {
    chess.value = dc.Chess.fromSetup(dc.Setup.standard);
    sanMoves.clear();
    _moves.clear();
    evaluation.value = null;
    winner.value = null;
    whiteTime.value = timeControl.value.initialSeconds;
    blackTime.value = timeControl.value.initialSeconds;
    _timer?.cancel();
    _startTimer();
  }

  String getFullPgn() {
    return PgnUtils.generatePgn(_moves);
  }
}
