/// Validates the name of a CG scene before it is saved.
///
/// Names must be non-empty and unique within the same visual novel scenario.
/// [currentName] is used when editing an existing CG so that keeping its own
/// name does not count as a duplicate.
String? validateCgSceneName(
  String rawName, {
  required Iterable<String> existingNames,
  String? currentName,
}) {
  final String name = rawName.trim();
  if (name.isEmpty) {
    return 'Please enter a name for the CG scene.';
  }

  final String normalizedName = name.toLowerCase();
  final String normalizedCurrentName = currentName?.trim().toLowerCase() ?? '';
  for (final String existingName in existingNames) {
    final String normalizedExistingName = existingName.trim().toLowerCase();
    if (normalizedExistingName == normalizedName &&
        normalizedExistingName != normalizedCurrentName) {
      return 'A CG scene with this name already exists.';
    }
  }

  return null;
}
