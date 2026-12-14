import 'package:civic_net/features/sos/presentation/widgets/sos_caution_notice.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('warns to use SOS with caution and that users are responsible', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SosCautionNotice()),
      ),
    );

    expect(find.text('Use with caution'), findsOneWidget);
    expect(find.textContaining('responsible for your actions'), findsOneWidget);
    expect(find.textContaining('suspended'), findsOneWidget);
  });
}
