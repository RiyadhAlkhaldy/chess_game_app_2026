import 'package:flutter_test/flutter_test.dart';
import 'package:chess_game_app/main.dart';
import 'package:get/get.dart';
import 'package:chess_game_app/core/services/stockfish_service.dart';
import 'package:dartz/dartz.dart';
import 'package:chess_game_app/core/error/failures.dart';
import 'package:chess_game_app/features/game/domain/entities/chess_game.dart';
import 'package:chess_game_app/features/game/domain/repositories/game_repository.dart';
import 'package:chess_game_app/features/game/presentation/controllers/game_controller.dart';
import 'package:mockito/mockito.dart';

class MockStockfishService extends Mock implements StockfishService {
  @override
  Future<void> init() async {}
  @override
  Stream<String> get engineOutput => const Stream.empty();
}

class MockGameRepository extends Mock implements GameRepository {
  @override
  Future<Either<Failure, ChessGame>> getActiveGame() async => Left(CacheFailure('No active game'));
}

void main() {
  testWidgets('Game page smoke test', (WidgetTester tester) async {
    // Setup dependencies
    final mockStockfish = MockStockfishService();
    final mockGameRepo = MockGameRepository();
    Get.put<StockfishService>(mockStockfish);
    Get.put<GameRepository>(mockGameRepo);
    Get.put(GameController(mockStockfish, mockGameRepo));

        // Build our app and trigger a frame.

        await tester.pumpWidget(const ChessApp());

    

        // Verify that the title is present.

        expect(find.text('Chess MVP'), findsOneWidget);

    

        // Cleanup

        Get.delete<GameController>();

        Get.delete<StockfishService>();

        Get.delete<GameRepository>();

      });

    }

    