import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

/// A static CG image attached to one visual novel scenario.
///
/// CGs are shown manually from the VN chat drawer, above the character sprite
/// and below the text box. They are not part of the AI prompt or chat history.
class CgSceneModel {
  final int? id;
  final int vnScenarioId;
  final String name;
  final String imagePath;

  CgSceneModel({
    this.id,
    required this.vnScenarioId,
    required this.name,
    required this.imagePath,
  });
}

extension CgSceneExtension on CgSceneModel {
  CgScenesCompanion toCompanion() {
    return CgScenesCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      vnScenarioId: Value(vnScenarioId),
      name: Value(name),
      imagePath: Value(imagePath),
    );
  }
}
