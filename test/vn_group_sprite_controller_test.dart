import 'dart:io';

import 'package:chatia_proj/materials/vn_group_character_sprite.dart';
import 'package:chatia_proj/models/vn_group_sentence.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const String mary = 'Mary';
  const String john = 'John';
  final File maryHappy = File('/fake/mary_happy.png');
  final File johnNeutral = File('/fake/john_neutral.png');

  VnGroupSentence sentence(String name, {File? expression}) {
    return VnGroupSentence(
      name: name,
      isPersona: false,
      sentence: 'text',
      expression: expression,
    );
  }

  VnGroupCharacterSpriteController buildController() {
    return VnGroupCharacterSpriteController(characterNames: [mary, john]);
  }

  group('VnGroupCharacterSpriteController', () {
    test('sprites do not appear before each character speaks', () {
      final controller = buildController();

      controller.setVnExpressions([
        sentence(mary, expression: maryHappy),
        sentence(''), // narration / name "None"
        sentence(john, expression: johnNeutral),
      ]);

      // Mary speaks first.
      expect(controller.appeared0, isTrue);
      expect(controller.appeared1, isFalse);
      expect(controller.speakingIndex, 0);
      expect(controller.expression0, maryHappy);
      expect(controller.expression1, isNull);

      // Narration: nobody speaks, John has not appeared yet.
      controller.next();
      expect(controller.speakingIndex, -1);
      expect(controller.appeared1, isFalse);
      expect(controller.expression0, maryHappy);

      // John's first speech.
      controller.next();
      expect(controller.appeared1, isTrue);
      expect(controller.speakingIndex, 1);
      expect(controller.expression1, johnNeutral);
    });

    test('a character never leaves the screen once appeared', () {
      final controller = buildController();

      controller.setVnExpressions([
        sentence(mary, expression: maryHappy),
        sentence(john, expression: johnNeutral),
        sentence(''), // narration
      ]);

      // Move to narration: both remain appeared, nobody is the active speaker,
      // and each one keeps the last sprite they loaded.
      controller.next(); // index 1 = John speaks
      controller.next(); // index 2 = narration
      expect(controller.speakingIndex, -1);
      expect(controller.appeared0, isTrue);
      expect(controller.appeared1, isTrue);
      expect(controller.expression0, maryHappy);
      expect(controller.expression1, johnNeutral);
    });

    test('when one speaks the other keeps the last sprite (dimmed state)', () {
      final controller = buildController();

      controller.setVnExpressions([
        sentence(mary, expression: maryHappy),
        sentence(john, expression: johnNeutral),
      ]);

      controller.next();
      expect(controller.speakingIndex, 1);
      expect(controller.appeared0, isTrue);
      expect(controller.expression0, maryHappy);
      expect(controller.expression1, johnNeutral);
    });

    test('seedState restores characters that spoke before the current message',
        () {
      final controller = buildController();

      // Reopened chat: the previous message had both characters, the current
      // message (excluded from seeding) only has Mary.
      controller.seedState(
        [
          sentence(mary, expression: maryHappy),
          sentence(john, expression: johnNeutral),
          sentence(mary, expression: maryHappy),
        ],
        excludeLast: 1,
      );

      expect(controller.appeared0, isTrue);
      expect(controller.appeared1, isTrue);
      expect(controller.expression0, maryHappy);
      expect(controller.expression1, johnNeutral);
    });

    test('seedState does not seed characters from the current message', () {
      final controller = buildController();

      // Brand new chat: the greeting is the only message, so excluding it
      // leaves nothing to seed and no sprite should appear yet.
      controller.seedState(
        [
          sentence(mary, expression: maryHappy),
          sentence(john, expression: johnNeutral),
        ],
        excludeLast: 2,
      );

      expect(controller.appeared0, isFalse);
      expect(controller.appeared1, isFalse);
      expect(controller.expression0, isNull);
      expect(controller.expression1, isNull);
    });

    test('user reply dims both characters', () {
      final controller = buildController();
      controller.seedState([
        sentence(mary, expression: maryHappy),
        sentence(john, expression: johnNeutral),
      ]);

      // The user's own reply is displayed as a single sentence.
      controller.setVnExpressions([
        VnGroupSentence(name: 'Player', isPersona: true, sentence: 'text'),
      ]);

      expect(controller.speakingIndex, -1);
      expect(controller.appeared0, isTrue);
      expect(controller.appeared1, isTrue);
      expect(controller.expression0, maryHappy);
      expect(controller.expression1, johnNeutral);
    });
  });
}
