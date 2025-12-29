class ChessClock {
  int whiteSeconds;
  int blackSeconds;
  bool isWhiteTurn;
  final int increment;

  ChessClock({
    required this.whiteSeconds,
    required this.blackSeconds,
    required this.isWhiteTurn,
    this.increment = 0,
  });

  void tick() {
    if (isWhiteTurn) {
      if (whiteSeconds > 0) whiteSeconds--;
    } else {
      if (blackSeconds > 0) blackSeconds--;
    }
  }

  void applyMove(bool wasWhiteTurn) {
    if (wasWhiteTurn) {
      whiteSeconds += increment;
    } else {
      blackSeconds += increment;
    }
    isWhiteTurn = !wasWhiteTurn;
  }
}
