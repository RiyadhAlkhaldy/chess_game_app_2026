import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import 'core/services/stockfish_service.dart';
import 'core/services/stockfish_service_impl.dart';
import 'features/game/data/models/chess_game_model.dart';
import 'features/game/data/repositories/game_repository_impl.dart';
import 'features/game/domain/repositories/game_repository.dart';
import 'features/game/presentation/controllers/game_controller.dart';
import 'features/game/presentation/pages/game_page.dart';
import 'features/settings/data/repositories/settings_repository_impl.dart';
import 'features/settings/domain/repositories/settings_repository.dart';
import 'features/settings/presentation/controllers/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize GetStorage
  await GetStorage.init();

  // Initialize Isar
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [ChessGameModelSchema],
    directory: dir.path,
  );
  Get.put<Isar>(isar);

  // Initialize Services
  final stockfishService = StockfishServiceImpl();
  await stockfishService.init();
  Get.put<StockfishService>(stockfishService);

  // Initialize Repositories
  Get.put<GameRepository>(GameRepositoryImpl(Get.find<Isar>()));
  Get.put<SettingsRepository>(SettingsRepositoryImpl(GetStorage()));

  // Initialize Controllers
  Get.put(SettingsController(
    Get.find<SettingsRepository>(),
    Get.find<StockfishService>(),
  ));
  Get.put(GameController(
    Get.find<StockfishService>(),
    Get.find<GameRepository>(),
  ));

  runApp(const ChessApp());
}

class ChessApp extends StatelessWidget {
  const ChessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Chess MVP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      home: const GamePage(),
    );
  }
}