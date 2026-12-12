import 'package:flutter/foundation.dart';

/// One step of the getting-started checklist (the example feature).
///
/// Immutable, with value equality. When your models grow, generate this boilerplate with
/// `freezed` (the Flutter architecture guide recommends it).
@immutable
class ChecklistItem {
  const ChecklistItem({required this.id, required this.title, required this.detail, this.done = false});

  final String id;
  final String title;
  final String detail;
  final bool done;

  ChecklistItem copyWith({bool? done}) => ChecklistItem(id: id, title: title, detail: detail, done: done ?? this.done);

  @override
  bool operator ==(Object other) =>
      other is ChecklistItem && other.id == id && other.title == title && other.detail == detail && other.done == done;

  @override
  int get hashCode => Object.hash(id, title, detail, done);
}
