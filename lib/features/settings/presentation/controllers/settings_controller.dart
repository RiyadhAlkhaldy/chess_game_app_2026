import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/services/stockfish_service.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsController extends GetxController {
  final SettingsRepository _settingsRepository;
  final StockfishService _stockfishService;

  SettingsController(this._settingsRepository, this._stockfishService);

  final Rx<AppSettings> settings = AppSettings.defaultSettings.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final result = await _settingsRepository.getSettings();
    result.fold(
      (failure) => null,
      (s) {
        settings.value = s;
        _stockfishService.setDifficulty(s.aiDifficulty);
        Get.changeThemeMode(s.themeMode);
      },
    );
  }

  void updateAiDifficulty(int level) {
    settings.value = settings.value.copyWith(aiDifficulty: level);
    _stockfishService.setDifficulty(level);
    _saveSettings();
  }

  void updateThemeMode(ThemeMode mode) {
    settings.value = settings.value.copyWith(themeMode: mode);
    Get.changeThemeMode(mode);
    _saveSettings();
  }

  void updateBoardTheme(String theme) {
    settings.value = settings.value.copyWith(boardTheme: theme);
    _saveSettings();
  }

  Future<void> _saveSettings() async {
    await _settingsRepository.saveSettings(settings.value);
  }
}
