import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/settings_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SettingsController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('AI Difficulty'),
            subtitle: Obx(() => Text('Level ${controller.settings.value.aiDifficulty}')),
            trailing: Obx(() => DropdownButton<int>(
                  value: controller.settings.value.aiDifficulty,
                  items: List.generate(8, (index) => index + 1)
                      .map((e) => DropdownMenuItem(value: e, child: Text('$e')))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) controller.updateAiDifficulty(val);
                  },
                )),
          ),
          ListTile(
            title: const Text('Theme Mode'),
            subtitle: Obx(() => Text(controller.settings.value.themeMode.name)),
            trailing: Obx(() => DropdownButton<ThemeMode>(
                  value: controller.settings.value.themeMode,
                  items: ThemeMode.values
                      .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
                      .toList(),
                  onChanged: (val) {
                    if (val != null) controller.updateThemeMode(val);
                  },
                )),
          ),
        ],
      ),
    );
  }
}
