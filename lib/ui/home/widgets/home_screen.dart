import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:ccz_flutter_starter/config/brand.dart';
import 'package:ccz_flutter_starter/routing/routes.dart';
import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';
import 'package:ccz_flutter_starter/ui/core/themes/tokens.dart';
import 'package:ccz_flutter_starter/ui/core/ui/app_logo.dart';

/// The first screen: a header with the brand, then the feature sections (`home_sections.dart`).
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.sections});

  final List<Widget> sections;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Text(Brand.appName),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => context.push(Routes.settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: Spacing.xl),
        children: [
          Container(
            margin: const EdgeInsets.all(Spacing.m),
            padding: const EdgeInsets.all(Spacing.l),
            decoration: BoxDecoration(
              gradient: colors.heroGradient.toLinearGradient(),
              borderRadius: BorderRadius.circular(Radii.l),
              border: Border.all(color: colors.divider),
            ),
            child: Row(
              children: [
                const AppLogo(),
                const SizedBox(width: Spacing.m),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(Brand.appName, style: textTheme.titleLarge?.copyWith(color: colors.textPrimary)),
                      if (Brand.tagline != null) ...[
                        const SizedBox(height: Spacing.xs),
                        Text(Brand.tagline!, style: textTheme.bodyMedium?.copyWith(color: colors.textPrimary)),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (sections.isEmpty)
            Padding(
              padding: const EdgeInsets.all(Spacing.m),
              child: Text(
                'Start building: add a feature folder in lib/ui/ and list it in home_sections.dart.',
                style: TextStyle(color: colors.textSecondary),
              ),
            ),
          ...sections,
        ],
      ),
    );
  }
}
