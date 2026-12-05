import 'package:shared_preferences/shared_preferences.dart';

/// How the user left the "Enjoying CivicNet?" sheet.
enum FeedbackPromptOutcome { rated, feedback, dismissed }

/// Decides when the "Enjoying CivicNet?" sheet may appear. Every way of
/// leaving the sheet is recorded, so it cannot come back on the next launch.
class FeedbackPromptPolicy {
  static const minLaunches = 5;
  static const maxDismissals = 3;

  static const _dismissedWait = Duration(days: 14);
  static const _feedbackWait = Duration(days: 60);
  static const _ratedWait = Duration(days: 180);

  static bool shouldShow({
    required int launchCount,
    required DateTime now,
    DateTime? lastShown,
    FeedbackPromptOutcome? lastOutcome,
    int dismissCount = 0,
    bool whatsNewShownThisLaunch = false,
  }) {
    if (whatsNewShownThisLaunch) return false;
    if (launchCount < minLaunches) return false;
    if (dismissCount >= maxDismissals) return false;
    if (lastShown == null || lastOutcome == null) return true;

    final wait = switch (lastOutcome) {
      FeedbackPromptOutcome.dismissed => _dismissedWait,
      FeedbackPromptOutcome.feedback => _feedbackWait,
      FeedbackPromptOutcome.rated => _ratedWait,
    };
    return now.difference(lastShown) >= wait;
  }
}

/// Persists the sheet's history in [SharedPreferences].
class FeedbackPromptStore {
  static const _timeKey = 'last_feedback_prompt_time';
  static const _outcomeKey = 'last_feedback_prompt_outcome';
  static const _dismissKey = 'feedback_prompt_dismiss_count';

  static Future<bool> shouldShow(
    SharedPreferences prefs, {
    required DateTime now,
    bool whatsNewShownThisLaunch = false,
  }) async {
    final timeStr = prefs.getString(_timeKey);
    final outcomeName = prefs.getString(_outcomeKey);
    return FeedbackPromptPolicy.shouldShow(
      launchCount: prefs.getInt('app_launch_count') ?? 0,
      now: now,
      lastShown: timeStr == null ? null : DateTime.tryParse(timeStr),
      lastOutcome: FeedbackPromptOutcome.values
          .where((o) => o.name == outcomeName)
          .firstOrNull,
      dismissCount: prefs.getInt(_dismissKey) ?? 0,
      whatsNewShownThisLaunch: whatsNewShownThisLaunch,
    );
  }

  static Future<void> record(
    FeedbackPromptOutcome outcome, {
    DateTime? now,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_timeKey, (now ?? DateTime.now()).toIso8601String());
    await prefs.setString(_outcomeKey, outcome.name);
    if (outcome == FeedbackPromptOutcome.dismissed) {
      await prefs.setInt(_dismissKey, (prefs.getInt(_dismissKey) ?? 0) + 1);
    }
  }
}
