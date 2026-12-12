import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/config/app_config.dart';
import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';
import 'package:ccz_flutter_starter/ui/core/themes/tokens.dart';
import 'package:ccz_flutter_starter/ui/core/view_models/app_view_model.dart';

/// Theme mode (system, light, dark) and build information.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.viewModel, required this.config});

  final AppViewModel viewModel;
  final AppConfig config;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListenableBuilder(
        listenable: viewModel,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(Spacing.m),
          children: [
            Text('Appearance', style: textTheme.titleMedium),
            const SizedBox(height: Spacing.s),
            SegmentedButton<ThemeMode>(
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('System'), icon: Icon(Icons.brightness_auto)),
                ButtonSegment(value: ThemeMode.light, label: Text('Light'), icon: Icon(Icons.light_mode)),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark'), icon: Icon(Icons.dark_mode)),
              ],
              selected: {viewModel.themeMode},
              // Material's segments are 40 dp tall; 48 dp meets the Android tap-target guideline.
              style: const ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(0, 48))),
              onSelectionChanged: (selection) => viewModel.setThemeMode.execute(selection.first),
            ),
            const SizedBox(height: Spacing.xl),
            Text('About this build', style: textTheme.titleMedium),
            const SizedBox(height: Spacing.s),
            Text(
              'Flavour: ${config.flavor.name}\n'
              'Data: ${config.usesSampleData ? 'built-in sample data' : config.apiBaseUrl}',
              style: TextStyle(color: context.colors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
