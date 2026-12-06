import 'package:chatia_proj/materials/vn_chatbox.dart';
import 'package:chatia_proj/materials/vn_group_chatbox.dart';
import 'package:chatia_proj/materials/vn_inline_reply_input.dart';
import 'package:chatia_proj/models/vn_group_sentence.dart';
import 'package:chatia_proj/vn_chat.dart' show VnSentence;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('inline reply input waits for a tap before focusing', (
    tester,
  ) async {
    final controller = TextEditingController();
    final List<String> sent = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: VnInlineReplyInput(
            controller: controller,
            onSend: (text) async => sent.add(text),
          ),
        ),
      ),
    );

    expect(tester.widget<TextField>(find.byType(TextField)).autofocus, isFalse);
    expect(tester.testTextInput.isVisible, isFalse);

    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.enterText(find.byType(TextField), 'Hello there');
    await tester.pump();
    await tester.tap(find.byIcon(Icons.send_rounded));
    await tester.pump();

    expect(sent, <String>['Hello there']);

    await tester.pumpWidget(const SizedBox.shrink());
    controller.dispose();
  });

  testWidgets('inline reply input limits lines when the keyboard is open', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    tester.view.viewInsets = const FakeViewPadding(bottom: 250);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetViewInsets);

    final controller = TextEditingController();

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          resizeToAvoidBottomInset: false,
          body: VnInlineReplyInput(
            controller: controller,
            onSend: (_) async {},
          ),
        ),
      ),
    );

    expect(tester.widget<TextField>(find.byType(TextField)).maxLines, 1);

    await tester.pumpWidget(const SizedBox.shrink());
    controller.dispose();
  });

  testWidgets('chatbox grows to make room for the floating reply input', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    tester.view.resetViewInsets();
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = VnChatBoxController()
      ..setVnSentences(<VnSentence>[
        VnSentence(name: 'Alice', isPersona: false, sentence: 'Hello'),
      ]);
    controller.typewriterNotifier.value = 'Hello';

    Future<void> pumpBox(Widget? replyInput) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: VnChatBox(controller: controller, replyInput: replyInput),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    await pumpBox(null);
    final double collapsedHeight = tester
        .getSize(find.byType(VnChatBox))
        .height;

    await pumpBox(
      const SizedBox(key: ValueKey<String>('reply-input'), height: 130),
    );
    final double expandedHeight = tester.getSize(find.byType(VnChatBox)).height;

    expect(expandedHeight, greaterThan(collapsedHeight));
    expect(find.byKey(const ValueKey<String>('reply-input')), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    controller.dispose();
  });

  testWidgets('group chatbox grows to make room for the floating reply input', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1.0;
    tester.view.resetViewInsets();
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = VnGroupChatBoxController()
      ..setVnSentences(<VnGroupSentence>[
        VnGroupSentence(name: 'Alice', isPersona: false, sentence: 'Hello'),
      ]);
    controller.typewriterNotifier.value = 'Hello';

    Future<void> pumpBox(Widget? replyInput) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomCenter,
              child: VnGroupChatBox(
                controller: controller,
                replyInput: replyInput,
              ),
            ),
          ),
        ),
      );
      await tester.pump();
    }

    await pumpBox(null);
    final double collapsedHeight = tester
        .getSize(find.byType(VnGroupChatBox))
        .height;

    await pumpBox(
      const SizedBox(key: ValueKey<String>('reply-input'), height: 130),
    );
    final double expandedHeight = tester
        .getSize(find.byType(VnGroupChatBox))
        .height;

    expect(expandedHeight, greaterThan(collapsedHeight));
    expect(find.byKey(const ValueKey<String>('reply-input')), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    controller.dispose();
  });
}
