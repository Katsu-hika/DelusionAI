import 'package:chatia_proj/core/expression_sheets.dart';
import 'package:chatia_proj/models/expression.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('expressionSheetFromZipFileName', () {
    test('maps the legacy standard archive to sheet 1', () {
      expect(expressionSheetFromZipFileName('expressions.zip'), 1);
    });

    test('maps the legacy NSFW archive to sheet 2', () {
      expect(expressionSheetFromZipFileName('expressions +18.zip'), 2);
    });

    test('maps the numbered sheet archives to their sheet number', () {
      expect(expressionSheetFromZipFileName('expressions_sheet_3.zip'), 3);
      expect(expressionSheetFromZipFileName('expressions-sheet-4.zip'), 4);
      expect(expressionSheetFromZipFileName('expressions sheet 10.zip'), 10);
      expect(expressionSheetFromZipFileName('expressions sheet 11.zip'), 11);
      expect(expressionSheetFromZipFileName('expressions sheet 25.zip'), 25);
      expect(expressionSheetFromZipFileName('expressions2.zip'), 2);
    });

    test('rejects non expression archives and invalid sheet numbers', () {
      expect(expressionSheetFromZipFileName('character.zip'), isNull);
      expect(expressionSheetFromZipFileName('expressions sheet 0.zip'), isNull);
      expect(
        expressionSheetFromZipFileName('expressions sheet abc.zip'),
        isNull,
      );
    });
  });
  group('ExpressionModel.toCompanion', () {
    test('maps an expression to a character expression row', () {
      final ExpressionModel expression = ExpressionModel(
        characterId: 42,
        name: 'neutral',
        meaning: '(Calm, standard, attentive)',
        expressionImgPath: '/documents/sheet1_neutral.png',
        sheet: 1,
      );

      final companion = expression.toCompanion();
      expect(companion.id.present, isFalse);
      expect(companion.characterId.value, 42);
      expect(companion.name.value, 'neutral');
      expect(companion.meaning.value, '(Calm, standard, attentive)');
      expect(
        companion.expressionImgPath.value,
        '/documents/sheet1_neutral.png',
      );
      expect(companion.sheet.value, 1);
    });
  });
}
