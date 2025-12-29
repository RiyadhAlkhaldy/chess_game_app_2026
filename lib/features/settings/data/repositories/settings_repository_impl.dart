import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final GetStorage _storage;
  static const _key = 'app_settings';

  SettingsRepositoryImpl(this._storage);

  @override
  Future<Either<Failure, AppSettings>> getSettings() async {
    try {
      final data = _storage.read(_key);
      if (data == null) return const Right(AppSettings.defaultSettings);
      
      return Right(AppSettings(
        aiDifficulty: data['aiDifficulty'] ?? 1,
        themeMode: ThemeMode.values[data['themeMode'] ?? 0],
        boardTheme: data['boardTheme'] ?? 'blue',
      ));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveSettings(AppSettings settings) async {
    try {
      await _storage.write(_key, {
        'aiDifficulty': settings.aiDifficulty,
        'themeMode': settings.themeMode.index,
        'boardTheme': settings.boardTheme,
      });
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
