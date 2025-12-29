import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../settings/presentation/pages/settings_page.dart';
import '../controllers/game_controller.dart';
import '../widgets/chess_board_widget.dart';
import '../widgets/move_history_widget.dart';
import '../widgets/game_result_overlay.dart';
import '../widgets/evaluation_bar.dart';
import '../../../../core/services/clipboard_service.dart';
import '../../../../core/utils/evaluation_parser.dart';

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chess MVP'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.to(() => const SettingsPage()),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.resetGame(),
          ),
        ],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),
                _buildPlayerInfo(context, 'Black', controller.blackTime, false),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.width - 16,
                        child: Obx(() {
                          final eval = controller.evaluation.value;
                          return EvaluationBar(
                            evaluation: eval ?? const EvaluationResult(score: 0.0, isMate: false),
                          );
                        }),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(child: ChessBoardWidget()),
                    ],
                  ),
                ),
                SizedBox(
                  height: 60,
                  child: Obx(() {
                    // Accessing sanMoves to make Obx reactive
                    final moves = controller.sanMoves.toList();
                    return MoveHistoryWidget(moves: moves);
                  }),
                ),
                const SizedBox(height: 20),
                _buildPlayerInfo(context, 'White', controller.whiteTime, true),
                const SizedBox(height: 20),
                Obx(() {
                  // Accessing isAiThinking to make Obx reactive
                  if (controller.isAiThinking.value) {
                    return const CircularProgressIndicator();
                  }
                  return const SizedBox.shrink();
                }),
                const SizedBox(height: 20),
              ],
            ),
          ),
          Obx(() {
            // Accessing winner to make Obx reactive
            final winner = controller.winner.value;
            if (winner != null) {
              return GameResultOverlay(
                winner: winner,
                onReset: () => controller.resetGame(),
                onCopyPgn: () {
                  final pgn = controller.getFullPgn();
                  ClipboardService.copy(pgn);
                  Get.snackbar('Copied', 'PGN copied to clipboard');
                },
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }

  Widget _buildPlayerInfo(
      BuildContext context, String name, RxInt time, bool isWhite) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            name,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Obx(() {
            // Accessing time.value to make Obx reactive
            final currentTime = time.value;
            final minutes = (currentTime / 60).floor().toString().padLeft(2, '0');
            final seconds = (currentTime % 60).toString().padLeft(2, '0');
            return Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '$minutes:$seconds',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'monospace',
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
