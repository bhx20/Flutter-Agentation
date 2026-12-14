import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_agentation/flutter_agentation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AgentationKeymap & Keyboard Shortcuts Test Suite', () {
    late AgentationController controller;
    late MemoryAnnotationStorage storage;

    setUp(() {
      storage = MemoryAnnotationStorage();
      controller = AgentationController(storage: storage);
    });

    test('AgentationKeymap generates valid shortcuts map with all actions', () {
      const keymap = AgentationKeymap();
      final map = keymap.toShortcutsMap();

      expect(
        map.containsKey(const SingleActivator(LogicalKeyboardKey.delete)),
        isTrue,
      );
      expect(
        map.containsKey(const SingleActivator(LogicalKeyboardKey.backspace)),
        isTrue,
      );
      expect(
        map.containsKey(const SingleActivator(LogicalKeyboardKey.escape)),
        isTrue,
      );
      expect(
        map.containsKey(
          const SingleActivator(LogicalKeyboardKey.enter, control: true),
        ),
        isTrue,
      );
      expect(
        map.containsKey(
          const SingleActivator(LogicalKeyboardKey.keyI, alt: true),
        ),
        isTrue,
      );
      expect(
        map.containsKey(
          const SingleActivator(LogicalKeyboardKey.keyV, alt: true),
        ),
        isTrue,
      );
      expect(
        map.containsKey(
          const SingleActivator(LogicalKeyboardKey.keyZ, control: true),
        ),
        isTrue,
      );
    });

    testWidgets(
      'selecting a comment marker and pressing Delete key deletes the comment from page',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: false,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );

        // 1. Create an annotation on the page
        final ann = await controller.createAnnotation(
          comment: 'Needs higher contrast',
          targetResult: const WidgetInspectionResult(
            identity: WidgetIdentity(id: 'w1', widgetType: 'Text'),
            bounds: WidgetBounds(x: 50, y: 50, width: 100, height: 30),
            context: WidgetContext.empty(),
            ancestors: [],
          ),
        );
        await tester.pumpAndSettle();

        expect(controller.annotations.length, equals(1));
        expect(find.byType(AnnotationMarker), findsOneWidget);

        // 2. Select the comment marker
        final marker = find.byType(AnnotationMarker);
        await tester.tap(marker);
        await tester.pumpAndSettle();

        expect(controller.activeAnnotation, isNotNull);
        expect(controller.activeAnnotation!.id, equals(ann.id));
        expect(find.byType(AnnotationDetailCard), findsOneWidget);

        // 3. Tap the Delete key on the keyboard
        await tester.sendKeyEvent(LogicalKeyboardKey.delete);
        await tester.pumpAndSettle();

        // 4. Verify comment was deleted and detail card closed
        expect(controller.annotations.isEmpty, isTrue);
        expect(controller.activeAnnotation, isNull);
        expect(find.byType(AnnotationMarker), findsNothing);
        expect(find.byType(AnnotationDetailCard), findsNothing);
      },
    );

    testWidgets(
      'selecting a comment marker and pressing Backspace key deletes the comment',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: false,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );

        final ann = await controller.createAnnotation(
          comment: 'Misaligned icon',
          targetResult: const WidgetInspectionResult(
            identity: WidgetIdentity(id: 'w2', widgetType: 'Icon'),
            bounds: WidgetBounds(x: 80, y: 80, width: 24, height: 24),
            context: WidgetContext.empty(),
            ancestors: [],
          ),
        );
        await tester.pumpAndSettle();

        // Select comment
        controller.viewAnnotation(ann);
        await tester.pumpAndSettle();
        expect(find.byType(AnnotationDetailCard), findsOneWidget);

        // Tap Backspace
        await tester.sendKeyEvent(LogicalKeyboardKey.backspace);
        await tester.pumpAndSettle();

        expect(controller.annotations.isEmpty, isTrue);
        expect(find.byType(AnnotationDetailCard), findsNothing);
      },
    );

    testWidgets('pressing Escape key dismisses active comment detail card', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: false,
              child: const Center(child: Text('Inspectable Widget')),
            ),
          ),
        ),
      );

      final ann = await controller.createAnnotation(
        comment: 'Check padding',
        targetResult: const WidgetInspectionResult(
          identity: WidgetIdentity(id: 'w3', widgetType: 'Card'),
          bounds: WidgetBounds(x: 20, y: 20, width: 200, height: 100),
          context: WidgetContext.empty(),
          ancestors: [],
        ),
      );
      await tester.pumpAndSettle();

      controller.viewAnnotation(ann);
      await tester.pumpAndSettle();
      expect(find.byType(AnnotationDetailCard), findsOneWidget);

      // Tap Escape key
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();

      // Annotation still exists, but detail card was dismissed
      expect(controller.annotations.length, equals(1));
      expect(controller.activeAnnotation, isNull);
      expect(find.byType(AnnotationDetailCard), findsNothing);
    });

    testWidgets(
      'in AnnotationPopup pressing Escape dismisses popup without adding note',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: false,
                child: const Center(child: Text('Target Button')),
              ),
            ),
          ),
        );

        controller.activate();
        controller.selectResult(
          const WidgetInspectionResult(
            identity: WidgetIdentity(id: 'btn1', widgetType: 'ElevatedButton'),
            bounds: WidgetBounds(x: 100, y: 100, width: 120, height: 40),
            context: WidgetContext.empty(),
            ancestors: [],
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(AnnotationPopup), findsOneWidget);

        // Press Escape
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(find.byType(AnnotationPopup), findsNothing);
        expect(controller.annotations.isEmpty, isTrue);
      },
    );

    testWidgets('in AnnotationPopup pressing Ctrl+Enter saves the annotation', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: false,
              child: const Center(child: Text('Target Button')),
            ),
          ),
        ),
      );

      controller.activate();
      controller.selectResult(
        const WidgetInspectionResult(
          identity: WidgetIdentity(id: 'btn2', widgetType: 'ElevatedButton'),
          bounds: WidgetBounds(x: 100, y: 100, width: 120, height: 40),
          context: WidgetContext.empty(),
          ancestors: [],
        ),
      );
      await tester.pumpAndSettle();

      // Enter comment
      final textField = find.descendant(
        of: find.byType(AnnotationPopup),
        matching: find.byType(TextField),
      );
      await tester.enterText(textField, 'Shortcut saved note');
      await tester.pump();

      // Send Ctrl+Enter
      await tester.sendKeyDownEvent(LogicalKeyboardKey.control);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.control);
      await tester.pumpAndSettle();

      // Verify annotation was saved
      expect(controller.annotations.length, equals(1));
      expect(
        controller.annotations.first.comment,
        equals('Shortcut saved note'),
      );
      expect(find.byType(AnnotationPopup), findsNothing);
    });

    testWidgets(
      'when settings panel is open, pressing Escape closes only settings panel and toolbar remains open',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: true,
                initialToolbarMinimized: false,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Open settings panel
        controller.openSettings();
        await tester.pumpAndSettle();

        expect(controller.isSettingsOpen, isTrue);
        expect(controller.isToolbarMinimized, isFalse);
        expect(find.text('Marker Color'), findsOneWidget);

        // Press Escape
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        // Settings panel is closed, but toolbar is STILL OPEN
        expect(controller.isSettingsOpen, isFalse);
        expect(controller.isToolbarMinimized, isFalse);
        expect(find.text('Marker Color'), findsNothing);
        expect(
          find.byKey(const ValueKey('agentation_floating_toolbar')),
          findsOneWidget,
        );

        // Press Escape a second time -> now toolbar minimizes
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        expect(controller.isToolbarMinimized, isTrue);
      },
    );

    testWidgets(
      'when layout mode is open, pressing Escape closes layout mode and toolbar remains open',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: true,
                initialToolbarMinimized: false,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // Open layout mode
        controller.openLayoutMode();
        await tester.pumpAndSettle();

        expect(controller.isLayoutModeOpen, isTrue);
        expect(controller.isToolbarMinimized, isFalse);
        expect(find.byType(ComponentPalette), findsOneWidget);

        // Press Escape
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();

        // Layout mode closes, but toolbar stays open
        expect(controller.isLayoutModeOpen, isFalse);
        expect(controller.isToolbarMinimized, isFalse);
        expect(find.byType(ComponentPalette), findsNothing);
      },
    );

    testWidgets(
      'single-key shortcuts P, L, H, C, X match upstream Agentation specifications',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: true,
                initialToolbarMinimized: false,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // P -> toggle freeze
        expect(controller.isFrozen, isFalse);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyP);
        await tester.pumpAndSettle();
        expect(controller.isFrozen, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyP);
        await tester.pumpAndSettle();
        expect(controller.isFrozen, isFalse);

        // L -> toggle layout mode
        expect(controller.isLayoutModeOpen, isFalse);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
        await tester.pumpAndSettle();
        expect(controller.isLayoutModeOpen, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
        await tester.pumpAndSettle();
        expect(controller.isLayoutModeOpen, isFalse);

        // Add annotation for H, C, X
        await controller.createAnnotation(comment: 'Test shortcut item');
        await tester.pumpAndSettle();
        expect(controller.annotations.length, equals(1));

        // H -> toggle markers visibility
        expect(controller.areCommentsVisible, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyH);
        await tester.pumpAndSettle();
        expect(controller.areCommentsVisible, isFalse);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyH);
        await tester.pumpAndSettle();
        expect(controller.areCommentsVisible, isTrue);

        // C -> copy feedback
        await tester.sendKeyEvent(LogicalKeyboardKey.keyC);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));
        expect(controller.isCopiedNotifier.value, isTrue);
        await tester.pump(const Duration(milliseconds: 1600));
        expect(controller.isCopiedNotifier.value, isFalse);

        // X -> clear annotations
        await tester.sendKeyEvent(LogicalKeyboardKey.keyX);
        await tester.pumpAndSettle();
        expect(controller.annotations.isEmpty, isTrue);
      },
    );

    testWidgets('Ctrl+Shift+F toggles feedback mode (toolbar minimization)', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: true,
              initialToolbarMinimized: false,
              child: const Center(child: Text('Inspectable Widget')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(controller.isToolbarMinimized, isFalse);

      // Send Ctrl+Shift+F to minimize
      await tester.sendKeyDownEvent(LogicalKeyboardKey.control);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shift);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shift);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.control);
      await tester.pumpAndSettle();

      expect(controller.isToolbarMinimized, isTrue);

      // Send Ctrl+Shift+F to expand
      await tester.sendKeyDownEvent(LogicalKeyboardKey.control);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shift);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyF);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shift);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.control);
      await tester.pumpAndSettle();

      expect(controller.isToolbarMinimized, isFalse);
    });

    testWidgets('single-key shortcuts are ignored when typing in a TextField', (
      tester,
    ) async {
      final textController = TextEditingController();
      final focusNode = FocusNode();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: true,
              child: Center(
                child: TextField(
                  focusNode: focusNode,
                  controller: textController,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Request focus directly
      focusNode.requestFocus();
      await tester.pumpAndSettle();
      expect(AgentationShortcuts.isEditingText(), isTrue);

      // Focus is in the text field
      expect(controller.isFrozen, isFalse);

      // Press 'P' -> Should not toggle freeze because user is typing
      await tester.sendKeyEvent(LogicalKeyboardKey.keyP);
      await tester.pumpAndSettle();

      expect(controller.isFrozen, isFalse);
      focusNode.dispose();
      textController.dispose();
    });

    testWidgets(
      'AnnotationDetailCard Enter key triggers Save and Escape cancels editing',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: false,
                child: const Center(child: Text('Inspectable Card')),
              ),
            ),
          ),
        );

        final ann = await controller.createAnnotation(
          comment: 'Initial note',
          targetResult: const WidgetInspectionResult(
            identity: WidgetIdentity(id: 'w_detail', widgetType: 'Card'),
            bounds: WidgetBounds(x: 40, y: 40, width: 100, height: 50),
            context: WidgetContext.empty(),
            ancestors: [],
          ),
        );
        await tester.pumpAndSettle();

        // Open detail card
        controller.viewAnnotation(ann);
        await tester.pumpAndSettle();

        final detailTextField = find.descendant(
          of: find.byType(AnnotationDetailCard),
          matching: find.byType(TextField),
        );
        expect(detailTextField, findsOneWidget);

        // Edit text and press Enter
        await tester.enterText(detailTextField, 'Updated note via Enter');
        await tester.pump();

        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        await tester.pumpAndSettle();

        // Card is saved and closed
        expect(find.byType(AnnotationDetailCard), findsNothing);
        expect(
          controller.annotations.first.comment,
          equals('Updated note via Enter'),
        );

        // Re-open card and test Escape
        controller.viewAnnotation(controller.annotations.first);
        await tester.pumpAndSettle();
        expect(find.byType(AnnotationDetailCard), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
        expect(find.byType(AnnotationDetailCard), findsNothing);
      },
    );

    testWidgets('Arrow keys nudge active annotation in layout mode', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: false,
              child: const Center(child: Text('Inspectable Widget')),
            ),
          ),
        ),
      );

      final ann = await controller.createAnnotation(
        comment: 'Nudge test',
        targetResult: const WidgetInspectionResult(
          identity: WidgetIdentity(id: 'w_nudge', widgetType: 'Container'),
          bounds: WidgetBounds(x: 100, y: 100, width: 80, height: 80),
          context: WidgetContext.empty(),
          ancestors: [],
        ),
      );
      await tester.pumpAndSettle();

      controller.openLayoutMode();
      controller.viewAnnotation(ann);
      await tester.pumpAndSettle();

      // Ensure text field is unfocused so we test canvas arrow nudging
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pumpAndSettle();

      final initialX = controller.activeAnnotation!.bounds.x;
      final initialY = controller.activeAnnotation!.bounds.y;

      // Nudge right by 1
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(controller.activeAnnotation!.bounds.x, equals(initialX + 1.0));

      // Nudge down by 1
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(controller.activeAnnotation!.bounds.y, equals(initialY + 1.0));

      // Nudge left with Shift by 20
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();
      expect(
        controller.activeAnnotation!.bounds.x,
        equals(initialX + 1.0 - 20.0),
      );
    });

    testWidgets(
      "'S' shortcut triggers annotation submission when canSend is true",
      (tester) async {
        bool wasSubmitted = false;
        controller.updateSettings(
          controller.settings.copyWith(mcpEnabled: true, autoSendMcp: false),
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: true,
                initialToolbarMinimized: false,
                mcpEnabled: true,
                onSubmit: (output, annotations) async {
                  wasSubmitted = true;
                },
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await controller.createAnnotation(comment: 'Submission item');
        await tester.pumpAndSettle();

        // Press 'S'
        await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
        await tester.pumpAndSettle();

        expect(wasSubmitted, isTrue);
      },
    );

    testWidgets(
      "'L' shortcut toggles layout mode and unminimizes toolbar if minimized",
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: FlutterAgentation(
                controller: controller,
                showToolbar: true,
                initialToolbarMinimized: true,
                child: const Center(child: Text('Inspectable Widget')),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(controller.isToolbarMinimized, isTrue);
        expect(controller.isLayoutModeOpen, isFalse);

        // Press 'L' to open layout mode even when toolbar was minimized
        await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
        await tester.pumpAndSettle();

        expect(controller.isLayoutModeOpen, isTrue);
        expect(controller.isToolbarMinimized, isFalse);
        expect(controller.isInspecting, isTrue);

        // Press 'L' again to close layout mode
        await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
        await tester.pumpAndSettle();

        expect(controller.isLayoutModeOpen, isFalse);
      },
    );

    testWidgets("Shift+'L' shortcut toggles layout mode", (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: FlutterAgentation(
              controller: controller,
              showToolbar: true,
              initialToolbarMinimized: false,
              child: const Center(child: Text('Inspectable Widget')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(controller.isLayoutModeOpen, isFalse);

      // Press Shift + L
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();

      expect(controller.isLayoutModeOpen, isTrue);

      // Press Shift + L again to close
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.keyL);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      await tester.pumpAndSettle();

      expect(controller.isLayoutModeOpen, isFalse);
    });
  });
}
