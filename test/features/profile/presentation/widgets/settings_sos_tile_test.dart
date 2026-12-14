import 'package:civic_net/features/profile/presentation/widgets/settings_sos_tile.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  Future<void> pump(WidgetTester tester, {required bool enabled}) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(body: SettingsSosTile(enabled: enabled)),
        ),
        GoRoute(path: '/sos', builder: (_, _) => const Text('SOS page')),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows an Emergency SOS row that opens /sos', (tester) async {
    await pump(tester, enabled: true);
    expect(find.text('Emergency SOS'), findsOneWidget);
    await tester.tap(find.text('Emergency SOS'));
    await tester.pumpAndSettle();
    expect(find.text('SOS page'), findsOneWidget);
  });

  testWidgets('is hidden when SOS is switched off', (tester) async {
    await pump(tester, enabled: false);
    expect(find.text('Emergency SOS'), findsNothing);
  });
}
