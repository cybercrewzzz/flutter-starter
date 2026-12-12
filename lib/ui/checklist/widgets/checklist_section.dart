import 'package:flutter/material.dart';

import 'package:ccz_flutter_starter/ui/checklist/view_models/checklist_view_model.dart';
import 'package:ccz_flutter_starter/ui/core/themes/app_colors.dart';
import 'package:ccz_flutter_starter/ui/core/themes/tokens.dart';
import 'package:ccz_flutter_starter/ui/core/ui/error_messages.dart';
import 'package:ccz_flutter_starter/ui/core/ui/state_views.dart';
import 'package:ccz_flutter_starter/utils/result.dart';

/// The example feature's view: no logic, only what the view model says.
class ChecklistSection extends StatefulWidget {
  const ChecklistSection({super.key, required this.viewModel});

  final ChecklistViewModel viewModel;

  @override
  State<ChecklistSection> createState() => _ChecklistSectionState();
}

class _ChecklistSectionState extends State<ChecklistSection> {
  @override
  void initState() {
    super.initState();
    widget.viewModel.toggle.addListener(_onToggleResult);
  }

  @override
  void didUpdateWidget(covariant ChecklistSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.viewModel != widget.viewModel) {
      oldWidget.viewModel.toggle.removeListener(_onToggleResult);
      widget.viewModel.toggle.addListener(_onToggleResult);
    }
  }

  @override
  void dispose() {
    widget.viewModel.toggle.removeListener(_onToggleResult);
    super.dispose();
  }

  void _onToggleResult() {
    final result = widget.viewModel.toggle.result;
    if (result is Error<void>) {
      widget.viewModel.toggle.clearResult();
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMessage(result.error))));
    }
  }

  @override
  Widget build(BuildContext context) {
    final vm = widget.viewModel;
    return ListenableBuilder(
      listenable: Listenable.merge([vm, vm.load]),
      builder: (context, _) {
        if (vm.load.running && vm.items.isEmpty) return const LoadingView(label: 'Loading the checklist');
        if (vm.load.result case Error(:final error)) {
          return ErrorView(message: errorMessage(error), onRetry: vm.load.execute);
        }
        if (vm.items.isEmpty) return const EmptyView(message: 'Nothing to do yet.');

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: Spacing.m),
              child: Text(
                'Getting started · ${vm.doneCount} of ${vm.items.length} done',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: Spacing.s),
            for (final item in vm.items)
              CheckboxListTile(
                value: item.done,
                onChanged: (_) => vm.toggle.execute(item),
                title: Text(item.title),
                subtitle: Text(item.detail, style: TextStyle(color: context.colors.textSecondary)),
                controlAffinity: ListTileControlAffinity.leading,
              ),
          ],
        );
      },
    );
  }
}
