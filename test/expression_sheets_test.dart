import 'package:chatia_proj/core/expression_sheets.dart';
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
      expect(expressionSheetFromZipFileName('expressions2.zip'), 2);
    });

    test('rejects non expression archives and out of range sheets', () {
      expect(expressionSheetFromZipFileName('character.zip'), isNull);
      expect(expressionSheetFromZipFileName('expressions sheet 11.zip'), isNull);
      expect(expressionSheetFromZipFileName('expressions sheet 0.zip'), isNull);
    });
  });
}
