import 'package:civic_net/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

double _ratio(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  const bg = AppColors.backgroundDark;
  const card = AppColors.surfaceDark;
  const field = AppColors.surfaceVariantDark;

  test('cards stand out from the dark background', () {
    expect(_ratio(card, bg), greaterThanOrEqualTo(1.1));
  });

  test('inputs and chips stand out from cards', () {
    expect(_ratio(field, card), greaterThanOrEqualTo(1.1));
  });

  test('the dark background is not near-black', () {
    expect(bg.computeLuminance(), greaterThanOrEqualTo(0.008));
  });

  test('text stays readable on every dark surface', () {
    for (final surface in [bg, card, field]) {
      expect(
        _ratio(AppColors.textPrimaryDark, surface),
        greaterThanOrEqualTo(7),
      );
      expect(
        _ratio(AppColors.textSecondaryDark, surface),
        greaterThanOrEqualTo(4.5),
      );
    }
  });

  test('dark theme cards get a subtle outline', () {
    final shape = AppTheme.darkTheme.cardTheme.shape as RoundedRectangleBorder;
    expect(shape.side.width, greaterThan(0));
  });
}
