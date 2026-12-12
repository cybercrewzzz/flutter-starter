import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';
import 'package:ccz_flutter_starter/ui/core/themes/tokens.dart';

/// Loading state with a label for screen readers.
class LoadingView extends StatelessWidget {
  const LoadingView({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.l),
        child: CircularProgressIndicator(semanticsLabel: label),
      ),
    );
  }
}

/// Error state: the message and one way out.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.l),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, color: context.colors.stateError, size: 32),
            const SizedBox(height: Spacing.s),
            Text(message, textAlign: TextAlign.center, style: TextStyle(color: context.colors.textSecondary)),
            const SizedBox(height: Spacing.m),
            FilledButton(onPressed: onRetry, child: const Text('Try again')),
          ],
        ),
      ),
    );
  }
}

/// Empty state.
class EmptyView extends StatelessWidget {
  const EmptyView({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.l),
        child: Text(message, textAlign: TextAlign.center, style: TextStyle(color: context.colors.textSecondary)),
      ),
    );
  }
}
