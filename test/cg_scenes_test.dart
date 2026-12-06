import 'package:chatia_proj/core/cg_scenes.dart';
import 'package:chatia_proj/models/cg_scene.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('validateCgSceneName', () {
    test('accepts a unique non-empty name', () {
      expect(
        validateCgSceneName(
          '  Beach sunset  ',
          existingNames: const ['Rooftop', 'Classroom'],
        ),
        isNull,
      );
    });

    test('rejects blank names', () {
      expect(
        validateCgSceneName('   ', existingNames: const []),
        'Please enter a name for the CG scene.',
      );
    });

    test('rejects duplicate names case-insensitively', () {
      expect(
        validateCgSceneName(
          'beach sunset',
          existingNames: const ['Beach Sunset'],
        ),
        'A CG scene with this name already exists.',
      );
    });

    test('allows keeping the current name while editing', () {
      expect(
        validateCgSceneName(
          'Beach Sunset',
          existingNames: const ['Beach Sunset', 'Rooftop'],
          currentName: 'Beach Sunset',
        ),
        isNull,
      );
    });
  });

  group('CgSceneModel.toCompanion', () {
    test('maps fields and omits a null id', () {
      final CgSceneModel cgScene = CgSceneModel(
        vnScenarioId: 7,
        name: 'Beach sunset',
        imagePath: '/documents/cg_beach.png',
      );

      final companion = cgScene.toCompanion();
      expect(companion.id.present, isFalse);
      expect(companion.vnScenarioId.value, 7);
      expect(companion.name.value, 'Beach sunset');
      expect(companion.imagePath.value, '/documents/cg_beach.png');
    });

    test('includes the id when editing an existing scene', () {
      final CgSceneModel cgScene = CgSceneModel(
        id: 12,
        vnScenarioId: 7,
        name: 'Rooftop',
        imagePath: '/documents/cg_rooftop.png',
      );

      final companion = cgScene.toCompanion();
      expect(companion.id.present, isTrue);
      expect(companion.id.value, 12);
    });
  });
}
