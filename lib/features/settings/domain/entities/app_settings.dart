import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class AppSettings extends Equatable {
  final int aiDifficulty;
  final ThemeMode themeMode;
  final String boardTheme; // 'blue', 'brown', 'green'

  const AppSettings({
    required this.aiDifficulty,
    required this.themeMode,
    required this.boardTheme,
  });

  @override
  List<Object?> get props => [aiDifficulty, themeMode, boardTheme];

  AppSettings copyWith({
    int? aiDifficulty,
    ThemeMode? themeMode,
    String? boardTheme,
  }) {
    return AppSettings(
      aiDifficulty: aiDifficulty ?? this.aiDifficulty,
      themeMode: themeMode ?? this.themeMode,
      boardTheme: boardTheme ?? this.boardTheme,
    );
  }

  static const defaultSettings = AppSettings(
    aiDifficulty: 1,
    themeMode: ThemeMode.system,
    boardTheme: 'blue',
  );
}
