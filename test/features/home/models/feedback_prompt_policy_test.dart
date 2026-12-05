import 'package:civic_net/features/home/models/feedback_prompt_policy.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final now = DateTime(2026, 12, 5, 12);

  bool show({
    int launches = 10,
    DateTime? last,
    FeedbackPromptOutcome? outcome,
    int dismissals = 0,
    bool whatsNew = false,
  }) => FeedbackPromptPolicy.shouldShow(
    launchCount: launches,
    lastShown: last,
    lastOutcome: outcome,
    dismissCount: dismissals,
    now: now,
    whatsNewShownThisLaunch: whatsNew,
  );

  group('shouldShow', () {
    test('waits until the user has opened the app 5 times', () {
      expect(show(launches: 4), isFalse);
      expect(show(launches: 5), isTrue);
    });

    test('never shows in the same launch as What\'s New', () {
      expect(show(whatsNew: true), isFalse);
    });

    test('a dismissal (swipe or Maybe later) waits 14 days', () {
      final outcome = FeedbackPromptOutcome.dismissed;
      expect(
        show(last: now.subtract(const Duration(days: 13)), outcome: outcome),
        isFalse,
      );
      expect(
        show(last: now.subtract(const Duration(days: 14)), outcome: outcome),
        isTrue,
      );
    });

    test('stops for good after 3 dismissals', () {
      expect(
        show(
          last: now.subtract(const Duration(days: 400)),
          outcome: FeedbackPromptOutcome.dismissed,
          dismissals: 3,
        ),
        isFalse,
      );
    });

    test('opening feedback waits 60 days, rating waits 180 days', () {
      expect(
        show(
          last: now.subtract(const Duration(days: 59)),
          outcome: FeedbackPromptOutcome.feedback,
        ),
        isFalse,
      );
      expect(
        show(
          last: now.subtract(const Duration(days: 60)),
          outcome: FeedbackPromptOutcome.feedback,
        ),
        isTrue,
      );
      expect(
        show(
          last: now.subtract(const Duration(days: 179)),
          outcome: FeedbackPromptOutcome.rated,
        ),
        isFalse,
      );
    });
  });

  group('store', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test(
      'records every outcome so the sheet cannot repeat each launch',
      () async {
        for (final outcome in FeedbackPromptOutcome.values) {
          SharedPreferences.setMockInitialValues({'app_launch_count': 9});
          await FeedbackPromptStore.record(outcome, now: now);
          final prefs = await SharedPreferences.getInstance();
          final ok = await FeedbackPromptStore.shouldShow(
            prefs,
            now: now.add(const Duration(days: 1)),
          );
          expect(ok, isFalse, reason: '$outcome must suppress the next day');
        }
      },
    );

    test('counts dismissals', () async {
      SharedPreferences.setMockInitialValues({'app_launch_count': 9});
      await FeedbackPromptStore.record(
        FeedbackPromptOutcome.dismissed,
        now: now,
      );
      await FeedbackPromptStore.record(
        FeedbackPromptOutcome.dismissed,
        now: now,
      );
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getInt('feedback_prompt_dismiss_count'), 2);
    });
  });
}
