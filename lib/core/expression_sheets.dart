import 'package:path/path.dart' as p;

/// Legacy limit used by the group expression screens. Character expression
/// sheets are unlimited; this only keeps the older group UI bounded.
const int kMaxExpressionSheets = 15;

/// Expression labels expected inside every expression sheet zip.
const List<String> kExpressionNames = [
  'neutral',
  'happy',
  'sad',
  'angry',
  'surprised',
  'flustered',
  'smug',
];

/// Description sent to the AI for each expression label.
const List<String> kExpressionMeanings = [
  '(Calm, standard, attentive)',
  '(Smiling, joyful, amused, grateful)',
  '(Disappointed, grieving, pained, remorseful)',
  '(Annoyed, furious, disgusted, defensive)',
  '(Shocked, wide-eyed, realizing something, curious)',
  '(Embarrassed, nervous, blushing, shy)',
  '(Confident, teasing, prideful, knowing)',
];

/// Human readable label used by the editor and the chat sheet picker.
String expressionSheetLabel(int sheet) => 'Expression Sheet $sheet';

/// Returns the expression sheet encoded in an imported zip file name, or null
/// when the file is not an expression sheet archive.
///
/// Supported names:
/// * `expressions.zip` (legacy standard set) -> sheet 1
/// * `expressions +18.zip` (legacy NSFW set) -> sheet 2
/// * `expressions sheet 3.zip`, `expressions sheet 11.zip`, ...
///
/// Separators are optional, so `expressions_sheet_3.zip`,
/// `expressions-sheet-3.zip` and `expressionssheet3.zip` are also accepted.
int? expressionSheetFromZipFileName(String fileName) {
  final String base = p.basenameWithoutExtension(fileName).toLowerCase().trim();
  final String normalized = base
      .replaceAll(RegExp(r'[_\-]+'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  if (normalized == 'expression' || normalized == 'expressions') {
    return 1;
  }

  // Legacy NSFW archive names.
  final String compact = normalized.replaceAll(' ', '');
  if (compact == 'expression+18' ||
      compact == 'expressions+18' ||
      compact == 'expression18' ||
      compact == 'expressions18' ||
      compact == 'expressionnsfw' ||
      compact == 'expressionsnsfw') {
    return 2;
  }

  final RegExpMatch? match = RegExp(
    r'^expressions?(?:[ ]?sheet)?[ ]?(\d{1,3})$',
  ).firstMatch(normalized);
  if (match == null) {
    return null;
  }

  final int? sheet = int.tryParse(match.group(1)!);
  if (sheet == null || sheet < 1) {
    return null;
  }
  return sheet;
}
