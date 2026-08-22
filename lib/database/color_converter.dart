import 'package:drift/drift.dart';
import 'package:flutter/material.dart';

class ColorConverter extends TypeConverter<Color, int> {
  const ColorConverter();

  @override
  Color fromSql(int fromDb) {
    // Transforma o int do banco de volta em Color
    return Color(fromDb);
  }

  @override
  int toSql(Color value) {
    // Transforma a Color em int para salvar no banco
    // Usando toARGB32() para compatibilidade com versões recentes do Flutter
    return value.toARGB32();
  }
}