import 'package:civic_net/features/events/presentation/screens/create_event_screen.dart';
import 'package:civic_net/features/events/presentation/viewmodels/events_viewmodel.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for the real view model, which needs Supabase.
class _FakeEventsViewModel extends GetxController implements EventsViewModel {
  final RxBool _loading = false.obs;

  @override
  bool get isLoading => _loading.value;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Always the Duo's window size: only the inset affects the offset.
Future<void> _pump(WidgetTester tester, double topInset) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = const Size(669, 951);
  tester.view.padding = FakeViewPadding(top: topInset);
  tester.view.viewPadding = FakeViewPadding(top: topInset);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: CreateEventScreen(),
    ),
  );
  await tester.pump();
}

double _contentTop(WidgetTester tester) =>
    tester.getTopLeft(find.byType(Form)).dy;

void main() {
  setUp(() {
    Get.reset();
    Get.put<EventsViewModel>(_FakeEventsViewModel());
  });
  tearDown(Get.reset);

  for (final (name, inset) in [
    ('iPhone with a notch', 47.0),
    ('iPhone with Dynamic Island', 59.0),
    ('iPhone 6.3-inch', 62.0),
    ('iPhone Duo held upright', 82.0),
  ]) {
    testWidgets('the form starts below the header with the inset of $name', (
      tester,
    ) async {
      await _pump(tester, inset);

      final headerBottom = tester.getBottomLeft(find.byType(AppBar)).dy;
      expect(headerBottom, inset + 80);
      expect(_contentTop(tester), greaterThan(headerBottom));
    });
  }

  for (final (name, inset) in [
    ('iPhone with a home button', 20.0),
    ('iPad 13-inch', 32.0),
  ]) {
    testWidgets('spacing is unchanged with the inset of $name', (tester) async {
      await _pump(tester, inset);

      expect(_contentTop(tester), 120);
    });
  }
}
