import 'package:flutter/material.dart';
import 'package:news_app/core/theme/theme_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ValueListenableBuilder<ThemeMode>(
              valueListenable: ThemeController.themeMode,
              builder: (context, mode, _) {
                final isLight = mode == ThemeMode.light;
                return SwitchListTile(
                  title: const Text('Light Mode'),
                  subtitle: Text(isLight ? 'Using light theme' : 'Using dark theme'),
                  value: isLight,
                  onChanged: (_) => ThemeController.toggle(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
