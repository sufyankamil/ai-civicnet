import 'package:civic_net/components/app_confirm_dialog.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:civic_net/theme/app_theme.dart';
import 'package:flutter/material.dart';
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
}
