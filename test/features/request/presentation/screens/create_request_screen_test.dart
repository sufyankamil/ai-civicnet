import 'package:civic_net/features/request/domain/repositories/request_repository.dart';
import 'package:civic_net/features/request/domain/usecases/request_usecases.dart';
import 'package:civic_net/features/request/presentation/screens/create_request_screen.dart';
import 'package:civic_net/features/request/presentation/viewmodels/request_viewmodel.dart';
import 'package:civic_net/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

/// The screen only calls the repository on submit, which these tests never do.
class _UnusedRepository implements RequestRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Always the Duo's window size: only the inset affects the offset, and the wide
/// glyphs of the test font overflow the voice card at phone width.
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
      home: CreateRequestScreen(),
    ),
  );
  await tester.pump();
}

/// Top of the form, whose first child is the AI Voice Assistant card.
double _contentTop(WidgetTester tester) =>
    tester.getTopLeft(find.byType(Form)).dy;

void main() {
  setUp(() {
    Get.reset();
    final repository = _UnusedRepository();
    Get.put(
      RequestViewModel(
        createHelpRequestUseCase: CreateHelpRequestUseCase(repository),
        getHelpRequestUseCase: GetHelpRequestUseCase(repository),
        getMyHelpRequestsUseCase: GetMyHelpRequestsUseCase(repository),
        updateRequestStatusUseCase: UpdateRequestStatusUseCase(repository),
        deleteHelpRequestUseCase: DeleteHelpRequestUseCase(repository),
      ),
    );
  });
  tearDown(Get.reset);

  // 82 is the iPhone Duo inner display held upright.
  for (final inset in [82.0, 120.0]) {
    testWidgets('the voice card starts below the header, top inset $inset', (
      tester,
    ) async {
      await _pump(tester, inset);

      final headerBottom = tester.getBottomLeft(find.byType(AppBar)).dy;
      expect(headerBottom, inset + 70);
      expect(find.text('AI Voice Assistant'), findsOneWidget);
      expect(_contentTop(tester), greaterThan(headerBottom));
    });
  }

  for (final (name, inset) in [
    ('iPhone with a notch', 47.0),
    ('iPhone with Dynamic Island', 59.0),
    ('iPhone 6.3-inch', 62.0),
    ('iPad 13-inch', 32.0),
  ]) {
    testWidgets('spacing is unchanged with the inset of $name', (tester) async {
      await _pump(tester, inset);

      expect(_contentTop(tester), 140);
    });
  }
}
