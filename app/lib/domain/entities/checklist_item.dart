import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

part 'checklist_item.freezed.dart';
part 'checklist_item.g.dart';

/// Note colors; map to the theme's noteRed / noteAmber / noteBlue tokens.
enum ChecklistColor { red, amber, blue }

/// One line of a trip's checklist. Also the wire format (matches the backend's ChecklistItem).
@freezed
abstract class ChecklistItem with _$ChecklistItem {
  const factory ChecklistItem({
    required String id,
    required String text,
    ChecklistColor? color,
    @Default(false) bool done,
    required DateTime updatedAt,
  }) = _ChecklistItem;

  factory ChecklistItem.fromJson(Map<String, dynamic> json) => _$ChecklistItemFromJson(json);
}

const maxChecklistItems = 50;
const maxChecklistTextLength = 200;

/// Shown while a trip's checklist has never been customized (`trip.checklist == null`).
List<ChecklistItem> defaultChecklist() {
  final now = DateTime.now().toUtc();
  ChecklistItem item(String text, ChecklistColor color) =>
      ChecklistItem(id: const Uuid().v4(), text: text, color: color, updatedAt: now);
  return [
    item('ID / passport', ChecklistColor.red),
    item('Phone charger', ChecklistColor.blue),
    item('Travel insurance', ChecklistColor.amber),
    item('Call the hotel', ChecklistColor.amber),
  ];
}
