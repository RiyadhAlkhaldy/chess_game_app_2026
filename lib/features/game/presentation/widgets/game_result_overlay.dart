import 'package:flutter/material.dart';

class GameResultOverlay extends StatelessWidget {
  final String winner;
  final VoidCallback onReset;
  final VoidCallback onCopyPgn;

  const GameResultOverlay({
    super.key,
    required this.winner,
    required this.onReset,
    required this.onCopyPgn,
  });

  @override
  Widget build(BuildContext context) {
    final String message = winner.toLowerCase() == 'draw' 
        ? 'It\'s a draw!' 
        : '${winner[0].toUpperCase()}${winner.substring(1)} wins!';

    return Container(
      color: Colors.black.withOpacity(0.7),
      child: Center(
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 40),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Game Over',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  message,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      onPressed: onCopyPgn,
                      child: const Text('Copy PGN'),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: onReset,
                      child: const Text('New Game'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}