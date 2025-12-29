class EvaluationResult {
  final double score; // Centipawns / 100 or Mate in X
  final bool isMate;

  const EvaluationResult({
    required this.score,
    required this.isMate,
  });
}

class EvaluationParser {
  static EvaluationResult? parse(String line) {
    if (!line.startsWith('info') || !line.contains('score')) return null;

    final parts = line.split(' ');
    
    // Check for centipawns
    final cpIndex = parts.indexOf('cp');
    if (cpIndex != -1 && cpIndex + 1 < parts.length) {
      final cp = int.tryParse(parts[cpIndex + 1]);
      if (cp != null) {
        return EvaluationResult(score: cp / 100.0, isMate: false);
      }
    }

    // Check for mate
    final mateIndex = parts.indexOf('mate');
    if (mateIndex != -1 && mateIndex + 1 < parts.length) {
      final mate = int.tryParse(parts[mateIndex + 1]);
      if (mate != null) {
        return EvaluationResult(score: mate.toDouble(), isMate: true);
      }
    }

    return null;
  }
}
