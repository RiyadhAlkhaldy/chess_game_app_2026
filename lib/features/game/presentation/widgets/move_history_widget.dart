import 'package:flutter/material.dart';

class MoveHistoryWidget extends StatelessWidget {
  final List<String> moves;

  const MoveHistoryWidget({super.key, required this.moves});

  @override
  Widget build(BuildContext context) {
    final List<String> movePairs = [];
    for (var i = 0; i < moves.length; i += 2) {
      final moveNumber = (i / 2).floor() + 1;
      final whiteMove = moves[i];
      final blackMove = (i + 1 < moves.length) ? moves[i + 1] : '';
      movePairs.add('$moveNumber. $whiteMove $blackMove'.trim());
    }

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: movePairs.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Chip(
            label: Text(movePairs[index]),
            backgroundColor: Colors.grey[200],
          ),
        );
      },
    );
  }
}
