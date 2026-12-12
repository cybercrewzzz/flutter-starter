import 'package:flutter/widgets.dart';
// starter:example-start
import 'package:provider/provider.dart';

import 'package:ccz_flutter_starter/ui/checklist/view_models/checklist_view_model.dart';
import 'package:ccz_flutter_starter/ui/checklist/widgets/checklist_section.dart';
// starter:example-end

/// The sections the home screen shows, in order. Add your features here.
///
/// Each section gets its view model from a `ChangeNotifierProvider`: created once, kept while the
/// home screen is shown (also when the route rebuilds), and disposed with it.
List<Widget> homeSections(BuildContext context) {
  return <Widget>[
    // starter:example-start
    ChangeNotifierProvider(
      create: (context) => ChecklistViewModel(repository: context.read()),
      child: Builder(builder: (context) => ChecklistSection(viewModel: context.read())),
    ),
    // starter:example-end
  ];
}
