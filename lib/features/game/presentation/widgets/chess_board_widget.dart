import 'package:flutter/material.dart';
import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' as dc;
import 'package:get/get.dart';
import '../controllers/game_controller.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';

class ChessBoardWidget extends StatelessWidget {
  const ChessBoardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<GameController>();

    return Obx(() {
      final chess = controller.chess.value;
      
      return LayoutBuilder(builder: (context, constraints) {
        return Chessboard(
          size: constraints.maxWidth,
          fen: chess.fen,
          orientation: dc.Side.white,
          game: GameData(
            playerSide: PlayerSide.both,
            sideToMove: chess.turn,
            validMoves: _getValidMoves(chess),
            onMove: (move, {isDrop}) {
              controller.onMove(move);
            },
            promotionMove: null,
            onPromotionSelection: (role) {
              // Handle promotion selection
            },
          ),
        );
      });
    });
  }

  ValidMoves _getValidMoves(dc.Chess chess) {
    final Map<dc.Square, ISet<dc.Square>> map = {};
    for (final entry in chess.legalMoves.entries) {
      map[entry.key] = ISet(entry.value.squares);
    }
    return IMap(map);
  }
}