import 'package:civic_net/core/services/version_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('shouldShowWhatsNew', () {
    test('a new install does not see What\'s New', () {
      expect(
        VersionService.shouldShowWhatsNew(last: null, current: '1.1.10+52'),
        isFalse,
      );
    });

    test('a build-number-only change does not show it', () {
      expect(
        VersionService.shouldShowWhatsNew(
          last: '1.1.10+51',
          current: '1.1.10+52',
        ),
        isFalse,
      );
    });

    test('a new version number shows it', () {
      expect(
        VersionService.shouldShowWhatsNew(
          last: '1.1.9+50',
          current: '1.1.10+52',
        ),
        isTrue,
      );
    });
  });

  test('the notes describe current features, not the old Aura launch', () {
    final titles = AppUpdates.currentUpdates.map((u) => u.title).toList();
    expect(titles, isNotEmpty);
    expect(titles, isNot(contains('Aura AI Assistant')));
    expect(titles, isNot(contains('Turbo Chat & Haptics')));
  });
}
