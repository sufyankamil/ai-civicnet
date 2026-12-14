import 'package:civic_net/components/app_confirm_dialog.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:civic_net/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  bool? result;

  Future<void> open(WidgetTester tester, {bool destructive = true}) async {
    result = null;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.darkTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                result = await showAppConfirmDialog(
                  context,
                  title: 'Delete request?',
                  message: 'This cannot be undone.',
                  confirmLabel: 'Delete',
                  cancelLabel: 'Cancel',
                  destructive: destructive,
                  icon: Icons.delete_outline_rounded,
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('shows title, message and both buttons', (tester) async {
    await open(tester);
    expect(find.text('Delete request?'), findsOneWidget);
    expect(find.text('This cannot be undone.'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline_rounded), findsOneWidget);
  });

  testWidgets('confirm returns true', (tester) async {
    await open(tester);
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(result, isTrue);
    expect(find.text('Delete request?'), findsNothing);
  });

  testWidgets('cancel returns false', (tester) async {
    await open(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('tapping outside counts as cancel', (tester) async {
    await open(tester);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(result, isFalse);
  });

  testWidgets('destructive confirm uses the theme error color', (tester) async {
    await open(tester);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    final bg = button.style!.backgroundColor!.resolve({});
    expect(bg, AppTheme.darkTheme.colorScheme.error);
  });

  testWidgets('non-destructive confirm uses the primary color', (tester) async {
    await open(tester, destructive: false);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    final bg = button.style!.backgroundColor!.resolve({});
    expect(bg, AppTheme.darkTheme.colorScheme.primary);
  });

  group('showAppInfoDialog', () {
    Future<void> openInfo(
      WidgetTester tester, {
      bool selectable = false,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: AppTheme.darkTheme,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Scaffold(
              body: TextButton(
                onPressed: () => showAppInfoDialog(
                  context,
                  title: 'Application Limit',
                  message: 'You can reapply in 3 days.',
                  buttonLabel: 'Got it',
                  icon: Icons.timer_outlined,
                  selectable: selectable,
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
    }

    testWidgets('shows one button and no cancel', (tester) async {
      await openInfo(tester);
      expect(find.text('Application Limit'), findsOneWidget);
      expect(find.text('You can reapply in 3 days.'), findsOneWidget);
      expect(find.text('Got it'), findsOneWidget);
      expect(find.byType(OutlinedButton), findsNothing);
      expect(find.byType(FilledButton), findsOneWidget);
    });

    testWidgets('the button closes it', (tester) async {
      await openInfo(tester);
      await tester.tap(find.text('Got it'));
      await tester.pumpAndSettle();
      expect(find.text('Application Limit'), findsNothing);
    });

    testWidgets('message can be selectable', (tester) async {
      await openInfo(tester, selectable: true);
      expect(find.byType(SelectableText), findsOneWidget);
    });
  });
}
