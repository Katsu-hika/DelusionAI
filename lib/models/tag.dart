import 'package:chatia_proj/database/database.dart';
import 'package:drift/drift.dart';

class Tag {
  int? id;
  final String name;

  Tag({this.id, required this.name});
}

extension TagExtension on Tag{
  TagsCompanion toCompanion(){
    return TagsCompanion(
      id: id == null ? const Value.absent() : Value(id!),
      name: Value(name)
    );
  }
}

