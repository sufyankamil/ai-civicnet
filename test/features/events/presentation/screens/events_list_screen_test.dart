import 'package:civic_net/features/events/models/event.dart';
import 'package:civic_net/features/events/presentation/screens/events_list_screen.dart';
import 'package:civic_net/features/events/presentation/viewmodels/events_viewmodel.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// Stands in for the real view model, which needs Supabase.
class _FakeEventsViewModel extends GetxController implements EventsViewModel {
  final RxList<Event> _none = <Event>[].obs;

  @override
  List<Event> get upcomingEvents => _none.toList();

  @override
  List<Event> get pastEvents => _none.toList();

  @override
  bool get isLoading => false;

  @override
  Future<void> fetchEvents() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Future<void> _pump(WidgetTester tester, Size size, double topInset) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.padding = FakeViewPadding(top: topInset);
  tester.view.viewPadding = FakeViewPadding(top: topInset);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: EventsListScreen(),
    ),
  );
  await tester.pump();
}

/// Top of the grey track around the Upcoming/Past tabs.
double _switchTop(WidgetTester tester) => tester
    .getTopLeft(
      find
          .ancestor(of: find.byType(TabBar), matching: find.byType(Container))
          .first,
    )
    .dy;

void main() {
  setUp(() {
    Get.reset();
    Get.put<EventsViewModel>(_FakeEventsViewModel());
  });
  tearDown(Get.reset);

  // 82 is the iPhone Duo inner display held upright.
  for (final inset in [82.0, 120.0]) {
    testWidgets('the switch starts below the header, top inset $inset', (
      tester,
    ) async {
      await _pump(tester, const Size(669, 951), inset);

      final headerBottom = tester.getBottomLeft(find.byType(AppBar)).dy;
      expect(headerBottom, inset + 80);
      expect(_switchTop(tester), greaterThan(headerBottom));
    });
  }

  for (final (name, size, inset) in [
    ('iPhone with a notch', const Size(390, 844), 47.0),
    ('iPhone with Dynamic Island', const Size(393, 852), 59.0),
    ('iPhone 6.3-inch', const Size(402, 874), 62.0),
    ('iPad 13-inch', const Size(1032, 1376), 32.0),
  ]) {
    testWidgets('spacing is unchanged on $name', (tester) async {
      await _pump(tester, size, inset);

      expect(_switchTop(tester), 152);
    });
  }
}
