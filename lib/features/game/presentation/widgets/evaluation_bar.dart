import 'package:flutter/material.dart';
import '../../../../core/utils/evaluation_parser.dart';

class EvaluationBar extends StatelessWidget {
  final EvaluationResult evaluation;

  const EvaluationBar({super.key, required this.evaluation});

  @override
  Widget build(BuildContext context) {
    // Normalize score for the bar (cap at +/- 5.0)
    final double displayScore = evaluation.isMate 
        ? (evaluation.score > 0 ? 5.0 : -5.0) 
        : evaluation.score.clamp(-5.0, 5.0);
    
    // Calculate percentage for black (0.0 to 1.0)
    // score 0.0 -> 0.5
    // score 5.0 -> 0.0 (white advantage)
    // score -5.0 -> 1.0 (black advantage)
    final double blackPercentage = ((-displayScore + 5.0) / 10.0).clamp(0.0, 1.0);

    final String text = evaluation.isMate 
        ? '#M${evaluation.score.toInt().abs()}' 
        : (evaluation.score >= 0 ? '+' : '') + evaluation.score.toStringAsFixed(2);

    return Container(
      width: 30,
      height: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
      ),
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Black advantage bar
          FractionallySizedBox(
            heightFactor: blackPercentage,
            widthFactor: 1.0,
            child: Container(color: Colors.black),
          ),
          // Evaluation text
          Positioned(
            top: evaluation.score >= 0 ? null : 10,
            bottom: evaluation.score >= 0 ? 10 : null,
            left: 0,
            right: 0,
            child: RotatedBox(
              quarterTurns: 0, // Keep vertical for now or rotate if width is small
              child: Center(
                child: Text(
                  text,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: evaluation.score >= 0 ? Colors.black : Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
