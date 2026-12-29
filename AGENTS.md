# AGENTS.md — CivicNet Development Guidelines & Agent Instructions

Welcome to **CivicNet** (`civic_net`). This document defines the engineering standards, architectural boundaries, coding rules, and workflows for all AI coding agents working on this codebase.

---

## 1. Project Mission & Core Overview

**CivicNet** is a futuristic, community-driven platform connecting people who need help with neighbors who can provide it.

### Core Features:
- **AI Opportunity Matching Engine**: Calculates an `AI Relevance Score` combining:
  1. **Proximity**: GPS location & distance calculation via Haversine formula.
  2. **Skillset Vector Similarity**: Google Gemini embeddings matched against requests via Supabase PostgreSQL `pgvector` RPC (`match_requests_v3`).
  3. **Urgency Weighting**: Priority boost for emergency tasks.
- **Real-Time Communication**: Supabase-powered private messaging unlocked only after helper acceptance.
- **Push Alerts**: Firebase Cloud Messaging (FCM) alerts for match updates and nearby urgent needs.
- **Design Language**: "Liquid Glass UI" / Premium AI Aura (dark-mode-first, glassmorphism, glowing micro-animations, vibrant violet accents `#7B61FF`).

---

## 2. Architecture & Directory Layout

CivicNet adheres strictly to **Feature-First Clean Architecture**:

```
lib/
├── core/             # App-wide constants, utilities, network helpers, base models
├── features/         # Feature modules (Strictly isolated)
│   ├── auth/         # Authentication, user profile, skill onboarding
│   ├── discover/     # Search, category browsing, AI match carousels
│   ├── events/       # Community events, RSVP, comment streams
│   ├── home/         # Action feed, urgent matching, map integration
│   └── request/      # Help request creation, helper selection, resolution
├── services/         # Infrastructure & external SDK singletons
│   ├── ai_service.dart          # Google Gemini embeddings & classification
│   ├── supabase_service.dart    # Database queries, RPCs, Auth, Realtime
│   ├── notification_service.dart # Firebase FCM push notifications
│   └── location_service.dart    # GPS geolocation & geocoding
├── components/       # Global reusable UI widgets (Buttons, Cards, Dialogs)
├── theme/            # Design tokens, Liquid Glass styles, colors, typography
└── main.dart         # App entry point, env loading, service registration
```

---

## 3. Mandatory Agent Guardrails & Coding Rules

### 📋 GitHub Issues-First Workflow (MANDATORY)
- **Always Create GitHub Issue First**: Before making, updating, or adding ANY changes to the codebase, ALWAYS create a GitHub issue first using GitHub MCP/tools describing the goal, rationale, and planned changes. Never write or modify code before an issue is created.
- **Never Commit or Push Directly to `main`**: All development and modifications must occur on a working/feature branch. Do not switch to a new branch for every small change; maintain progress on the active branch, but NEVER commit or push directly to `main`.

### 🧪 Test-Driven Development (MANDATORY)
Whenever adding or updating a feature (or fixing a bug), follow the Red → Green → Refactor cycle. Tests come **before** the implementation.
1. **Red**: Write test cases first that describe the expected behavior (happy path, edge cases, error/null-location paths). Run them and confirm they fail for the right reason.
2. **Green**: Write the minimum implementation needed to make the tests pass.
3. **Refactor**: Clean up the code while keeping the tests green.

Rules:
- Never write implementation code for a feature before its tests exist.
- Bug fixes start with a failing regression test that reproduces the bug.
- Put tests under `test/`, mirroring the `lib/` structure (e.g. `lib/features/request/viewmodels/x.dart` → `test/features/request/viewmodels/x_test.dart`). Use widget tests for UI behavior.
- Business logic in ViewModels and Services must be unit tested. Mock external dependencies (Supabase, Gemini, FCM, location); tests must never hit real network services or use real secrets.
- When updating existing behavior, update the affected tests first, then change the code.
- Do not delete or weaken existing tests just to get a change passing.

### 🧠 Feature Memory Log (MANDATORY)
After completing any feature, update, or bug fix, summarize the changes and append an entry to the **Feature Log** at the bottom of this file, so future agents know what already exists and do not repeat work.
- **Before starting** any task, read the Feature Log and check whether the work (or something similar) was already done. Extend existing code instead of duplicating it.
- Add the entry in the same branch/PR as the change, newest entries first.
- Each entry has: date, short title, issue/PR link (if any), what changed, key files touched, and notes/gotchas (decisions made, things deliberately not done).
- Keep entries brief (3–6 lines). Record the *what and why*, not a full diff.

### 🛡️ Security & Environment
- **Never Hardcode Secrets**: Never expose Supabase keys, Google Maps API keys, or Gemini API keys in Dart code. Always access them via `.env` / `flutter_dotenv`.
- **Preserve `.env.example`**: If adding a new environment variable, update `.env.example` with a placeholder description.
- **Row Level Security (RLS)**: Any new Supabase table or RPC must have strict RLS policies enabled.

### 🏛️ Feature-First Clean Architecture
- **No Direct Cross-Feature Coupling**: Feature modules must never directly import internal files from another feature. If a widget or logic is shared by 2+ features, promote it to `lib/components/`, `lib/core/`, or `lib/services/`.
- **State Separation**:
  - Keep UI widgets stateless or presentation-focused.
  - Business logic and network coordination belong in ViewModels or dedicated Services.
  - Listen to reactive streams cleanly (`onAuthStateChange`, realtime channels) and ensure `dispose()` is called on controllers and subscriptions to prevent memory leaks.

### 🎨 Design System Integrity ("Liquid Glass UI")
- **Dark Mode First**: Maintain high visual contrast and futuristic glass aesthetics.
- **Color Tokens**: Use existing theme constants (`#7B61FF` primary accent, deep purple/slate dark backgrounds). Never introduce arbitrary hardcoded hexadecimal colors.
- **Typography**: Adhere to `Poppins` font family hierarchy defined in `theme/`.
- **Haptic Feedback**: Use `AppHaptic` wrapper for button taps, pull-to-refreshes, and modal dismissals to preserve the tactile experience.

### 🧪 Error Handling & Resilience
- All network or AI service calls must be wrapped in `try/catch` blocks.
- Surface errors gracefully using the in-app notification system (`Toastification` or app dialogs) rather than raw print/throw statements in production paths.
- Guard against null location data when device location permissions are denied.

---

## 4. Workflows & Command Reference

### Running the App
```zsh
# Run on currently active device/simulator:
flutter run

# Run targeting specific simulator:
flutter run -d "iPhone 16 Pro"
flutter run -d macos
flutter run -d chrome
```

### Dependency Management & Asset Generation
```zsh
# Fetch packages:
flutter pub get

# Generate app icons / splash screens (when updating assets):
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

### Testing (TDD)
```zsh
# Run all tests:
flutter test

# Run a single test file while developing (Red → Green loop):
flutter test test/path/to/feature_test.dart
```

### Static Analysis & Verification
```zsh
# Verify code health before completing tasks:
flutter analyze
```

---

## 5. Agent Verification Checklist

Before considering any task complete:
1. Confirm tests were written **before** the implementation and that `flutter test` passes.
2. Run `flutter analyze` and confirm 0 errors or warnings introduced.
3. Verify cross-platform UI responsiveness (check both iOS and Android layouts).
4. Ensure no `.env` or sensitive credentials were accidentally staged or committed.
5. Verify that newly added assets or fonts are declared in `pubspec.yaml`.
6. Append a summary entry to the Feature Log below.

---

## 6. Feature Log

Newest first. Format:

```
### YYYY-MM-DD — Title (#issue / PR link)
- What changed:
- Key files:
- Notes / gotchas:
```

### 2026-12-29 — Header no longer covers Events, New Request and Create Event (#152)
- What changed: these screens run their body behind the header and used a fixed top offset (136 + 16, 140 and 120). On the opened iPhone Duo held upright the top inset is 82 pt, so the header (inset + 80 or 70) covered the first 10-12 pt of the Upcoming/Past switch and the AI Voice card. Create Event overlapped for any inset above 40 pt, so also on ordinary iPhones. The offset is now `AdaptiveLayout.contentTop`: the old value, or inset + header height + 8 when that is larger. Events and New Request look the same as before on iPhone (inset up to 62) and iPad; Create Event moves down on iPhones with a notch or Dynamic Island.
- Key files: `lib/core/utils/adaptive_layout.dart`, `events_list_screen.dart`, `create_request_screen.dart`, `create_event_screen.dart`, tests in `test/features/{events,request}/presentation/screens/`.
- Notes / gotchas: read the inset from the screen's own context, above its `Scaffold`; inside the body `MediaQuery` padding already includes the header. The other screens with `extendBodyBehindAppBar` already use the real inset or a `SafeArea`. Checked on the simulator (iOS 27.2, sample data): all three on the Duo open and upright, Create Event and Events on iPhone 17. The App Store captures from #149 still show the old layout.

### 2026-12-29 — App Store header, search results image and promotional text (#150)
- What changed: header (3840x1646) and search results (3840x2560) creative assets, and a 156-character promotional text (limit 170). No app code changed.
- Key files: `docs/app-store/screenshots/creative/`, `docs/app-store/promotional-text.txt`, `source/creative.html` (add `&guide` to the URL to see Apple's safe area), `source/avatars/`, `source/render.sh creative`.
- Notes / gotchas: both images are optional and show on iOS/iPadOS 27 or later. A search results image replaces the screenshots in search, so upload it only if that is wanted. Apple does not allow prices, web addresses or unearned awards in these images.

### 2026-12-29 — App Store screenshots for iPhone Duo (#149)
- What changed: the same six screens for the iPhone Duo slot, captured on the inner display held upright (2007x2853). No app code changed.
- Key files: `docs/app-store/screenshots/iphone-duo/*.png`, `source/frames-duo.html`, `source/raw-duo/`, `source/render.sh` (now `[iphone|ipad|duo]`).
- Notes / gotchas: Apple also accepts 1398x2034 (outer display), not made here. Found while capturing, not fixed: on Duo the taller status bar area makes the header cover the top of the Upcoming/Past switch on Events and of the AI Voice card on New Request. The New Request capture was taken with the page pulled down so the card shows whole; the Events image covers it with the enlarged card.

### 2026-12-29 — App Store screenshots for iPhone and iPad (#147)
- What changed: six designed images each for iPhone 6.9" (1320x2868), iPhone 6.1"/6.3" (1206x2622, scaled from the 6.9" set) and iPad 13" (2064x2752): Home, AI matching, Chat, New Request, Community Assets, Events. No app code changed.
- Key files: `docs/app-store/screenshots/*.png` (iPhone 6.9"), `docs/app-store/screenshots/iphone-6.3/*.png`, `docs/app-store/screenshots/ipad/*.png`, `docs/app-store/screenshots/source/` (`frames.html`, `frames-ipad.html`, `raw/`, `raw-ipad/`, `render.sh`).
- Notes / gotchas: edit headlines or colours in the HTML templates, then run `source/render.sh [iphone|ipad]` (needs Google Chrome on macOS). The captures use made-up people and posts served by a temporary local mock that is not in the repo, so new captures need sample data again. No Map image, because nothing in the app links to `/map`. Upload to App Store Connect is manual.

### 2026-12-14 — iOS: CocoaPods removed, Swift Package Manager only (#140)
- What changed: `pod deintegrate`; deleted `ios/Podfile` and `Podfile.lock`; dropped the Pods-Runner includes from `ios/Flutter/{Debug,Release}.xcconfig`, the empty Pods group from the pbxproj and `Pods.xcodeproj` from the workspace; removed the `pod install` step from `testflight.yml`.
- Key files: `ios/Flutter/*.xcconfig`, `ios/Runner.xcodeproj/project.pbxproj`, `ios/Runner.xcworkspace/contents.xcworkspacedata`, `.github/workflows/testflight.yml`.
- Notes / gotchas: the Podfile's `PERMISSION_*` macros are gone. Under SPM, `permission_handler_apple` turns each permission on from its `NS*UsageDescription` key in `ios/Runner/Info.plist` (notifications is on by default), so a new permission needs its Info.plist key, and DerivedData cleared once since the manifest result is cached. Run `pod deintegrate` with `LANG=en_US.UTF-8` or it crashes on Ruby 4. Verified: debug and release `flutter build ios --no-codesign` with no CocoaPods warning; photo, camera/mic, speech and notification handlers are in the release binary. TestFlight workflow not run yet.

### 2026-12-14 — Chat: messages no longer vanish while sending (#144)
- What changed: `ChatDetailScreen` called `getMessagesStream()` in `build`, so every rebuild (send, keyboard, long-press, setState) opened a new realtime stream and `StreamBuilder` showed its empty `initialData` until it reloaded: old messages vanished and came back. New `ConversationMessageFeed` (a `ValueNotifier<ConversationFeedState>`) opens the stream once per open screen, keeps the latest list, keeps the last list on stream errors, and is disposed with the screen. The screen uses a `ValueListenableBuilder` instead of the `StreamBuilder`.
- Key files: `lib/features/chat/presentation/viewmodels/conversation_message_feed.dart`, `chat_detail_screen.dart`, `test/features/chat/conversation_message_feed_test.dart`.
- Also: sends no longer get rejected while one is in flight (the composer was already cleared, so the second message was lost). `OrderedSendQueue` runs them one at a time in the order typed; a failed or throwing send resolves to false and does not block the next. `ChatViewModel.isSending` now means "any send in flight". The send button stays enabled and always shows the send icon (each bubble shows "Sending..."). A failed send puts its text back in the composer if the composer is empty.
- Notes / gotchas: never create a stream inside `build`; open it in `initState`. Still open in chat: a new device whose key can't unwrap the conversation key shows "[Encrypted message]" / an empty history. Checked on the iOS simulator: 3 sends, earlier messages stayed on screen.

### 2026-12-14 — Flutter 3.50: material_ui / cupertino_ui and package upgrades (#138)
- What changed: imports moved from the deprecated `package:flutter/material.dart` / `cupertino.dart` to `material_ui` / `cupertino_ui` (via `dart fix --apply --code=deprecated_member_use`); `MaterialApp` uses `...GlobalMaterialLocalizations.delegates` (Material + Cupertino + Widgets). All packages upgraded, majors included (Firebase 5/17/6, go_router 18, flutter_local_notifications 23, geocoding 5, upgrader 14, purchases_flutter 12, share_plus 13, ...). Dart SDK `^3.14.0`; CI/TestFlight on Flutter 3.50.2; Android `compileSdk` 37. geocoding 5 needs `Geocoding().placemarkFromCoordinates`; speech_to_text uses `listenOptions: stt.SpeechListenOptions(...)`; Supabase init uses `publishableKey`; private fields use `this._x` initializing formals (Dart 3.14 lint).
- Key files: `pubspec.yaml`, `lib/main.dart`, `lib/l10n/app_localizations.dart` (generated), `create_event_screen.dart`, `sos_country_lookup.dart`, `chat_detail_screen.dart`, `voice_task_sheet.dart`, `startup_service.dart`, `firebase_service.dart`, `.github/workflows/{dart,testflight}.yml`, `android/app/build.gradle.kts`, iOS Podfile.lock / pbxproj / Package.resolved.
- Notes / gotchas: `flutter_secure_storage` held at 10.x on purpose: v11 can't read data stored with pre-v10 ciphers (chat keys); move to 11 in a later release. FCM `getToken`/`onTokenRefresh` kept with `// ignore: deprecated_member_use`: the new `register()`/`onRegistered` give a Firebase Installation ID, not the FCM token the `notify-*` edge functions send to, so app and backend must migrate together. All iOS plugins are now Swift Packages; CocoaPods could be removed (`pod deintegrate`, drop the Pods xcconfig includes) in a follow-up. Verified: analyze clean, 248 tests pass, Android debug APK and iOS debug (no codesign) build. Not run on a device.

### 2026-12-05 — SOS in Settings, calmer popups, lighter dark mode (issue not filed: `gh` token was invalid)
- What changed: the SOS button left Home; Settings has an "Emergency SOS" row (`SettingsSosTile`, still behind `SOS_ENABLED`) that opens `/sos`, and the SOS page starts with a caution notice (`SosCautionNotice`: use with caution, you are responsible for your actions, misuse can get the account suspended). The "Enjoying CivicNet?" sheet now follows `FeedbackPromptPolicy`/`FeedbackPromptStore`: from the 5th launch, every way of leaving it is recorded (swipe/tap outside = dismissed), waits 14 days after a dismissal (stops after 3), 60 after opening feedback, 180 after rating, and never shares a launch with What's New. What's New (`VersionService.shouldShowWhatsNew`) shows only when the version number changes (not the build), never on a fresh install, and `AppUpdates` now lists Pro, Gulf greetings and the dark mode change instead of the old Aura notes. Dark tokens are lighter (`backgroundDark` #1A1928, `surfaceDark` #252438, `surfaceVariantDark` #312F48), dark `cardTheme` has a soft outline, poll/guild cards and the briefing card use theme tokens or stronger tints.
- Key files: `settings_sos_tile.dart`, `sos_caution_notice.dart`, `sos_sheet.dart`, `settings_screen.dart`, `home_screen.dart`, `feedback_prompt_policy.dart`, `version_service.dart`, `app_theme.dart`, `poll_card.dart`, `guild_card.dart`, `community_briefing_card.dart`, tests under `test/features/{sos,profile,home}`, `test/core/services`, `test/theme`.
- Also: new reusable `AppConfirmDialog` / `showAppConfirmDialog` (`lib/components/app_confirm_dialog.dart`, themed card, optional icon, destructive red confirm, returns bool) replaces the platform alert for Delete Request on the request screen. It is now used for every simple two-button confirm: delete/block/delete message/delete conversation (chat), start new chat and exit (support), log out of device(s) (sessions), log out (profile), delete event, confirm completion, delete announcement, delete asset. Not converted on purpose: dialogs with their own content (report user/report dialog with a text field, borrow asset, mark-completed applicant list, trust score, success dialog), the regional-update prompt. One-button notices (verified leader, application limit, contact support) use `showAppInfoDialog` (same widget with no cancel button, optional selectable text).
- Notes / gotchas: SOS still creates a `help_requests` row (the helper flow needs it); whether to drop it was left undecided. Many other screens still use their own white/black tints, so dark mode may need more per-screen passes. Not checked on a device yet. Update `AppUpdates` for each release.

### 2026-12-05 — Android: Play requirements (target API 36, no exact alarms) (#133)
- What changed: `targetSdk` 35 -> 36; removed `SCHEDULE_EXACT_ALARM` and `USE_EXACT_ALARM` from the manifest; local notifications (delayed and the 11:00 daily check-in) now use `AndroidScheduleMode.inexactAllowWhileIdle` with no exact-then-inexact fallback; build number 51 -> 52 (`1.1.10+52`).
- Key files: `android/app/build.gradle.kts`, `android/app/src/main/AndroidManifest.xml`, `lib/services/notification_service.dart`, `pubspec.yaml`.
- Notes / gotchas: the daily check-in can now arrive a few minutes late, which is fine for a reminder. Google restricts exact-alarm permissions to alarm/calendar apps. Release signing needs `android/key.properties` (git-ignored) pointing at the upload keystore; without it the AAB is unsigned and Play rejects it. Play wants an AAB (`flutter build appbundle --release`), not an APK. Not run on an Android 16 device yet.

### 2026-12-05 — Website: fix link preview card (#131)
- What changed: new 1200x630 `og-image.png` (app icon, name, tagline on the brand gradient). `og:image` now points at it with width, height and alt, `twitter:card` is `summary_large_image`, and `og:title` / `og:description` were reworded (the description mentions the Android beta).
- Key files: `website/index.html`, `website/og-image.png`.
- Also: on the landing page safety list, kept "Messages are encrypted" but replaced the "Every conversation has its own key" line with "Your chats stay between you and your helper." (no claims about how the keys work). `privacy.html` and `child-safety.html` still mention HTTPS/TLS in transit, left as is.
- Notes / gotchas: the old square `og-icon.png` was letterboxed in wide cards (LinkedIn); it is kept in the folder but no longer referenced. Platforms cache previews, so re-scrape the link (LinkedIn Post Inspector) after deploying. The image was generated with a one-off Swift/AppKit script, not committed; recreate it from `app_icon.png` if the branding changes. Static page, so no tests added.

### 2026-12-05 — Android toolchain and Firebase upgrade (#129)
- What changed: Gradle 9.1.0, AGP 9.0.1, Kotlin 2.3.20 and newer Firebase Gradle plugins (perf 2.0.2, google-services 4.6.0, crashlytics 3.0.8). The app now uses AGP built-in Kotlin (removed `android.builtInKotlin=false`, `android.newDsl=false` and the `kotlin-android` plugin; Kotlin `jvmTarget` set to 11). `compileSdk` is forced to 36 on plugin subprojects. `firebase_core` 4.15.2, `firebase_messaging` 16.7.1, `firebase_crashlytics` 5.4.1, `firebase_performance` 0.11.7 (plus transitive packages). `startup_service.dart` hides `FirebaseService` from `firebase_core`, which now exports a class of that name.
- Key files: `android/build.gradle.kts`, `android/settings.gradle.kts`, `android/app/build.gradle.kts`, `android/gradle.properties`, `android/gradle/wrapper/gradle-wrapper.properties`, `pubspec.lock`, `lib/services/startup_service.dart`, iOS `Package.resolved` files.
- Notes / gotchas: `firebase_performance` 0.11.2 never compiled its Kotlin under AGP 9, which forced the Firebase upgrade. `kotlin.android` stays declared in `settings.gradle.kts` (apply false) only to satisfy Flutter's minimum Kotlin check. Release AAB and `flutter build ios --no-codesign` build, analyze is clean and tests pass; push, Crashlytics and Performance were not run on a device. Several plugins still apply KGP themselves (build warning).

### 2026-12-01 — Website: Android beta signup section (#126)
- What changed: new "Android beta" section and nav link on the landing page. The email form opens a prefilled mail to the CivicNet inbox so Gmail addresses can be added to the Play closed-test tester list.
- Key files: `website/index.html`.
- Notes / gotchas: no backend; signup relies on the visitor sending the mail. Swap the mailto for a Google Form if volume grows. Static page, so no tests added.

### 2026-11-28 — TestFlight builds can include SOS (#124)
- What changed: the TestFlight workflow has a new manual-run checkbox `sos_enabled` (default off). The build job writes `SOS_ENABLED=<value>` into the generated `.env`, so a build includes the SOS button only when the box is ticked. Local builds still use the `SOS_ENABLED` line in your own `.env`.
- Key files: `.github/workflows/testflight.yml`.
- Notes / gotchas: the workflow builds its own `.env` from GitHub secrets, so before this change TestFlight/App Store builds could never show SOS. Tick it only after `sos_schema.sql`, `notify-sos`, the website policy and the App Store privacy labels are live. `app-store-release.yml` only submits an existing build and needs no change. CI config, so no automated test; the YAML was parsed to check it is valid.

### 2026-11-28 — SOS: tokens now register with a location (#122)
- What changed: a two-simulator test found an SOS alerting nobody (`{"alerted":0,"total":0}`) because the helper's `device_tokens` row had NULL lat/lng. `lastKnownDeviceLocation` and the country lookup only read `Geolocator.getLastKnownPosition()`, which is empty on iOS until something else asks for location. New `approximateDeviceLocation()` (`lib/services/approximate_location.dart`): never prompts; with permission it uses the known position, otherwise takes one low-accuracy fix (5 s timeout, no GPS). Used for token registration and for the emergency-number country lookup (renamed `countryFromApproximateLocation`). `DeviceLocation` moved there and is still exported from `device_token_service.dart`. Privacy wording changed from "last known location" to "approximate location".
- Key files: `lib/services/approximate_location.dart`, `device_token_service.dart`, `sos_country_lookup.dart`, `sos_viewmodel.dart`, `privacy_policy_screen.dart`, `website/privacy.html`, `test/services/approximate_location_test.dart`.
- Notes / gotchas: existing rows with NULL location stay NULL until the app next starts (token sync re-sends when the location becomes known); `sos_recipient_tokens` skips rows without a location on purpose. To debug SOS delivery, read `net._http_response` (webhook results: `{"alerted":N,"total":M}`) and `device_tokens`. Redeploy the website after merging.

### 2026-11-28 — SOS emergency number follows the location country (#120)
- What changed: the Call button on the SOS form and the running-SOS page now dials the emergency number of the country of the device's last known location (`countryFromLastKnownLocation`: permission already granted, no prompt, no GPS start, then the phone's own geocoder), falling back to the phone's region setting, then 112. `SosViewModel.emergencyNumber` starts from the region and switches when `refreshEmergencyNumber()` returns (once per session, 4 s timeout, any failure keeps the region number). Privacy Policy (website and in-app) says the coordinates go to Apple/Google's place lookup and the result is not stored.
- Key files: `lib/features/sos/data/sos_country_lookup.dart`, `sos_viewmodel.dart`, `sos_sheet.dart`, `sos_waiting_screen.dart`, `privacy_policy_screen.dart`, `website/privacy.html`, tests in `test/features/sos/`.
- Notes / gotchas: a fixed `countryCode` passed to `SosSheet`/`SosWaitingScreenBody` still overrides it (used by tests). An `Obx` must always read an observable, so the number getter reads `emergencyNumber.value` even when overridden. The number table in `emergency_numbers.dart` still needs a check before release. Redeploy the website after merging.

### 2026-11-28 — SOS button moved out of the Home header (#118)
- What changed: the red SOS pill in the Home header overflowed the row (by 0.64 px on an iPhone Air, worse on smaller phones or with both update reminders). It is gone from the header; `SosFloatingButton` (`lib/features/home/presentation/widgets/sos_floating_button.dart`) is a 56 px round red button at the bottom left of Home (same height as the Aura orb on the right), shown only with `SOS_ENABLED=true`. It only opens `/sos`.
- Key files: `sos_floating_button.dart`, `home_screen.dart`, `home_app_bar.dart`, `test/features/home/widgets/sos_floating_button_test.dart`.
- Notes / gotchas: the header row has little spare width (greeting, history, update reminders, avatar); do not add more buttons to it.

### 2026-11-28 — Fix SOS SQL test on databases with real device tokens (#116)
- What changed: `sql_scripts/tests/sos_test.sql` now counts only the tokens it creates (prefix `tok-`) and names them in the failure message. It used to count every row in `device_tokens`, so on production, where real devices near the test location (Mumbai) were already registered, it failed with "got 2" although `sos_recipient_tokens` was correct.
- Key files: `sql_scripts/tests/sos_test.sql`.
- Notes / gotchas: SQL tests that run against a shared database must not assume the tables they read are empty.

### 2026-11-28 — Privacy Policy and Terms cover Emergency SOS (#114)
- What changed: Privacy Policy (website and in-app) gains "Emergency SOS and Location": the push token plus approximate location (rounded to about 550 m) used to find people near an SOS, removed on sign-out and ignored after 30 days, and the exact SOS location shown only to the sender and an accepted helper (others see about 110 m); helpers within about 2 km get a push. Terms gain "Emergency SOS": not an emergency service, call local emergency number first, limits, possible suspension for misuse. Dates bumped to November 28, 2026; sections renumbered.
- Key files: `website/privacy.html`, `website/terms.html`, `privacy_policy_screen.dart`, `terms_of_service_screen.dart`, `legal_screens_subscription_test.dart`.
- Notes / gotchas: the text describes what the code does today (device_tokens rounding in `register_device_token`, 30-day filter in `sos_recipient_tokens`, `onSignedOut`); if those change, update the policy. Redeploy the website (`npx wrangler deploy` in `website/`) before SOS is switched on, and update the App Store Connect privacy labels by hand (Precise Location, Device ID / other identifiers). Have a lawyer read the SOS wording before release.

### 2026-11-28 — SOS part 3: the SOS screens (#108, part 3 of 3)
- What changed: new `lib/features/sos/` (domain, data, presentation, di). A red SOS pill in the home header opens one page, `/sos`: the alert form (national emergency number first with a Call button, the "not an emergency service" notice, an optional note, and a press-and-hold-2-seconds button, `HoldToConfirmButton`) or, once an SOS runs, the live page (helpers alerted, minutes left, "See who offered to help" to the existing `/request/:id`, "I'm safe"). Server errors (10-minute limit, 3 per day, already active, not signed in) and a missing location are shown in plain words. English and Hindi. `SosViewModel` is a GetX controller registered in `main.dart` via `initSosDI`.
- Key files: `lib/features/sos/**`, `lib/core/config/feature_flags.dart`, `home_app_bar.dart`, `app_router.dart` (`/sos`, login-protected), `main.dart`, `.env.example`, tests in `test/features/sos/` (32+).
- Notes / gotchas: ships OFF. The button only appears with `SOS_ENABLED=true` in `.env`; turn it on after the part-1 SQL is applied and `notify-sos` is deployed. Home talks to SOS only by route (`/sos`) so features stay decoupled. The hold uses a `Listener`, not a `GestureDetector`, so the hold starts at once; screen-reader users get a long-press action instead of holding. Emergency numbers are a small built-in table (IN, AE, SA, QA, KW, OM, BH, GB, US, CA, AU, NZ, BD, else 112): have them checked before release. Tapping an SOS push now opens the request (`routeForNotification` in `lib/services/notification_route.dart`, tested, replaces the inline type checks in `FirebaseService`; before this an SOS type would have opened nothing). Not done: sound or vibration pattern for incoming SOS, a helper-side SOS card (helpers open the normal request screen from the push), trusted contacts.

### 2026-11-28 — SOS part 2: device token registration (#108, part 2 of 3)
- What changed: `DeviceTokenService` (`lib/services/device_token_service.dart`) registers this device's FCM token and last-known location (no prompts, no GPS start) with the `register_device_token` RPC from part 1. It re-sends only when the token changes, after 6 hours, or after moving more than 500 m, never throws, and removes the token before sign-out (`onSignedOut`) at the three sign-out sites. `FirebaseService` syncs after getting the token, on `onTokenRefresh` and when a user signs in.
- Key files: `lib/services/device_token_service.dart`, `firebase_service.dart`, `supabase_service.dart`, `auth_remote_data_source.dart`, `auto_logout_wrapper.dart`, `test/services/device_token_service_test.dart` (10 tests).
- Notes / gotchas: needs `sql_scripts/sos_schema.sql` (PR for part 1) applied first, otherwise the RPC call fails quietly (logged as a warning, never shown to the user). The token must be removed while still signed in, because after sign-out the server cannot tell whose it is; any new sign-out path must call `DeviceTokenService.shared.onSignedOut()` first. Registering this also lets us later replace the all-users `global_requests` topic with distance-based pushes.

### 2026-11-28 — SOS backend: schema, RPCs and notify-sos (#108, part 1 of 3)
- What changed: `sql_scripts/sos_schema.sql` adds `help_requests.is_sos/sos_expires_at/sos_notified_at/sos_alert_count`, `sos_locations` (exact location, readable only by the requester and an accepted helper), `device_tokens` (location rounded to about 550 m) with `register_device_token`/`unregister_device_token`, `create_sos` (hold-to-confirm happens in the app; server limits: one active SOS, 1 per 10 min, 3 per 24 h; public lat/lng rounded to about 110 m), `end_sos`, and `sos_recipient_tokens` (service role only; radius, 30-day freshness, block-aware). New edge function `notify-sos` sends the push to those tokens only, claims the SOS first so a repeated webhook cannot double-send, and requires an `x-webhook-secret` header. `notify-new-request` now skips SOS rows so SOS is not broadcast to everyone.
- Key files: `sql_scripts/sos_schema.sql`, `sql_scripts/tests/sos_test.sql`, `supabase/functions/notify-sos/`, `supabase/functions/notify-new-request/index.ts`, `supabase/config.toml`.
- Notes / gotchas: nothing here is applied or deployed by the PR: the owner applies the SQL, deploys both functions, sets `NOTIFY_SOS_SECRET` and creates the `notify_on_sos` webhook (steps at the top of `sos_schema.sql`). The SQL and edge function were not run (no Postgres or Deno in the dev environment; only syntax-checked), so run `tests/sos_test.sql` on a DEV project first. Parts 2 and 3: Flutter device-token registration, then the SOS screens.

### 2026-11-28 — Design note for Emergency SOS and Offers board (#108, #109)
- What changed: `docs/design/sos-and-offers.md` proposes both features, SOS first. No code yet.
- Key files: `docs/design/sos-and-offers.md`.
- Notes / gotchas: findings that shape the work: push is topic-only (`global_requests`, `user_<id>`) and no device tokens are stored, so SOS needs a `device_tokens` table and a new geo-targeted edge function; items to lend are already covered by `community_assets`, so Offers is for time and skills; every new request currently pings all users.

### 2026-11-28 — Clearer Pro status text on the subscription screen (#106)
- What changed: the status block a Pro user sees on `/subscription` now says what happens on which date. Trial that will convert: "Free trial active" + "Your trial ends on <date>. You'll be charged then unless you cancel." Cancelled trial: "…You won't be charged." Paid and renewing: "Renews on <date>". Paid and cancelled: "Ends on <date>. You keep Pro until then." A hint under Manage subscription says to cancel or change the plan in App Store settings. English and Hindi.
- Key files: `paywall_screen.dart` (`_statusLine`), `app_en.arb`, `app_hi.arb`, `paywall_screen_test.dart`.
- Notes / gotchas: for a trial the expiry date is the trial end, so the date shown is the day the first charge happens. The app does not know the plan price at this point (`SubscriptionState` has no plan), so the price is not shown; add it to `SubscriptionState` if wanted.

### 2026-11-27 — Pro badge on the profile (#104)
- What changed: new `ProBadge` (`lib/components/pro_badge.dart`), a small white "PRO" pill with a medal icon that listens to `SubscriptionService` and draws nothing for free users. It shows next to the name in the profile header and in the collapsed app bar, for active Pro and free-trial users, and updates live when the subscription changes. New l10n key `proBadgeLabel` (en, hi) for the accessibility label; the "PRO" text reuses `settingsProBadge`.
- Key files: `lib/components/pro_badge.dart`, `profile_screen.dart`, `app_en.arb`, `app_hi.arb`, `test/components/pro_badge_test.dart`.
- Notes / gotchas: only the signed-in user's own profile shows it. Showing it on other people's profiles needs a server-side field others can read (the `subscriptions` table is private to its owner), e.g. an `is_pro` flag kept in sync by the `revenuecat-webhook` function; not done.

### 2026-11-27 — Website v2: dark mode, request demo, FAQ, device-frame showcase (#102)
- What changed: `website/index.html` gets a dark theme (follows the system, header toggle remembers the choice, `data-theme` on `<html>`), an interactive "Try posting a request" demo (keyword-based category and example helpers, illustration only, built with `textContent` so typed text is never parsed as HTML), a FAQ with `FAQPage` JSON-LD, and a "See it in action" section with three real app screens (`website/shots/`) inside CSS device frames, each at a different scroll-parallax depth (swipeable row on phones).
- Key files: `website/index.html`, `website/shots/request.png`, `aura.png`, `community.png`.
- Notes / gotchas: screenshots are from the simulator with the owner's test account; the Aura one has a white strip (`.mask`) over the "free AI actions left" line, which showed 0. Retake the shots whenever the UI changes, ideally with clean demo requests. Capturing live demo requests was tried and dropped: the debug build lags and creating a request fires the `notify-new-request` push webhook to every user, so pause that webhook first if you ever do it. Static site, no automated tests: checked with `wrangler dev` in light, dark and 375 px. Deploy with `npx wrangler deploy` from `website/`.

### 2026-11-27 — Landing page motion: parallax and scroll progress (#100)
- What changed: `website/index.html` gets restrained motion. Hero headline words rise in once on load. The distance-rings illustration has parallax on scroll (rings and labels drift slower than the page, request chips faster) and, on desktop with a mouse, follows the pointer slightly. The "How a request works" line fills and step markers light up as you scroll. The CivicNet Pro check marks pop in once.
- Key files: `website/index.html` (CSS block "Motion" and the script at the end of the body).
- Notes / gotchas: all of it is off under `prefers-reduced-motion` (a head script only adds the `js` class when motion is allowed, so reduced-motion and no-JS visitors get the finished static state). Parallax uses the CSS `translate` property so it composes with the chips' own `transform` anchor. Static site, no automated tests: checked with `wrangler dev` (scroll values, timeline, ticks, console, 375 px overflow). Deploy with `npx wrangler deploy` from `website/`.

### 2026-11-27 — In-app legal links point at civicnet.app (#98)
- What changed: new `LegalLinks` (`lib/core/utils/legal_links.dart`) with `https://civicnet.app/privacy` and `/terms`. The privacy screen's "View Full Policy Online" button and the sign-up screen's Terms link use it instead of the old `privacypolicy-ruddy.vercel.app` host.
- Key files: `lib/core/utils/legal_links.dart`, `privacy_policy_screen.dart`, `signup_screen.dart`, tests in `test/core/utils/legal_links_test.dart` and `test/features/profile/presentation/screens/legal_screens_subscription_test.dart`.
- Notes / gotchas: the password-reset `redirectTo` in `auth_remote_data_source.dart` still uses the old Vercel host on purpose. Move it to `https://civicnet.app/reset` only after that URL is in Supabase Auth's redirect allow-list, otherwise reset links break.

### 2026-11-27 — New civicnet.app website on Cloudflare (#96)
- What changed: new landing page at `/` (hero with a distance-rings illustration, how a request works, matching, CivicNet Pro, safety, App Store link). The privacy policy moved from `index.html` to `privacy.html` (`/privacy`), content unchanged. Legal and other pages now link home and to each other; the old external privacy link in `delete.html` is gone. Added `404.html`, resized icons, `wrangler.jsonc` (assets from `website/`, custom domains civicnet.app and www) and `.assetsignore`.
- Key files: `website/index.html`, `website/privacy.html`, `website/wrangler.jsonc`, `website/.assetsignore`, `website/vercel.json` (kept working for the old deployment).
- Notes / gotchas: deploy needs a one-time `npx wrangler login` by the owner, then `npx wrangler deploy` in `website/`. The App Store listing must use https://civicnet.app/privacy and /terms. The old Vercel deployment stays up for old links and for any Supabase auth email redirect that still points at it; check Supabase Auth URL settings before retiring it. Static site, so no automated tests: checked with `wrangler dev` (all routes 200, 404 page, config files not served) and in the browser at desktop and 375 px widths.

### 2026-11-26 — Local StoreKit config for the paywall (#94)
- What changed: added `ios/Runner/CivicNetProducts.storekit` (group `CivicNet Pro`, `civicnet_pro_monthly` $2.99 and `civicnet_pro_annual` $14.99, each with a 7-day free trial) and set it on the shared `Runner` scheme's Run action so the simulator can return prices before App Store Connect products are approved.
- Key files: `ios/Runner/CivicNetProducts.storekit`, `ios/Runner.xcodeproj/xcshareddata/xcschemes/Runner.xcscheme`.
- Notes / gotchas: only applies when launched from Xcode (open `Runner.xcworkspace`, Run), not `flutter run`. Prices are placeholders; the real ones live in App Store Connect. Not tested automatically (config only). RevenueCat's Test Store key is an alternative that works with `flutter run`, but never ship a `test_` key.

### 2026-11-26 — Terms and Privacy Policy cover CivicNet Pro subscriptions (#92)
- What changed: Terms gained a Subscriptions section (price/period shown at purchase, Apple/Google billing, auto-renewal with the 24-hour cancel rule, trial, refunds via the store, lapse returns to the free AI allowance). Privacy Policy now lists RevenueCat and Google Gemini, purchase/subscription data and AI usage. Dates bumped to November 26, 2026.
- Key files: `website/terms.html`, `website/index.html` (the privacy policy), `terms_of_service_screen.dart`, `privacy_policy_screen.dart`, `test/features/profile/presentation/screens/legal_screens_subscription_test.dart`.
- Notes / gotchas: the policy lives in three places: `website/index.html`, the in-app screen, and an older external copy (`privacypolicy-ruddy.vercel.app`, linked from the in-app screen) that this change does not touch, so check it matches or point the link at the website. Prices are not hardcoded (they come from the store). App Store Connect privacy labels (Purchases, User ID) must be updated by hand. Text is English only; the legal screens are not localized.

### 2026-11-26 — Build TestFlight IPAs with the iOS 27 SDK (#88)
- What changed: `testflight.yml` build job now selects the newest `/Applications/Xcode_27*.app` and fails if the runner has none (ITMS-90725: iOS 27 SDK required from April 2027). Verified locally: `flutter build ios --release --no-codesign` on Xcode 27.2 succeeds (DTSDKName iphoneos27.2).
- Key files: `.github/workflows/testflight.yml`.
- Notes / gotchas: `app-store-release.yml` only submits an existing build, so it is unchanged. `macos-latest` only has Xcode up to 26.6, so the build job runs on GitHub's `xcode-27` runner label (Xcode 27.2). Known upstream issue actions/runner-images#14837: unlocking a freshly created keychain can fail on this image; if signing fails, try an empty keychain password. No automated test: this is CI config.

### 2026-11-25 — Adapt to the iPhone Duo and other large windows (#86 / PR #87)
- What changed: the app now fills the whole window on large screens (no width cap) and may rotate there; phones stay portrait only. On iOS the orientation rule lives in `AppDelegate.application(_:supportedInterfaceOrientationsFor:)` (screen of the window's own scene: under 600 pt short side = portrait, else all). `Info.plist` declares all four orientations and no longer sets `UIRequiresFullScreen`. Non-iOS keeps a Dart rule in `AdaptiveContentFrame` (display-based). The splash centres on the full screen (no side inset). `HomeAppBar` no longer draws its own purple glow (clipped to the safe area it showed as a rectangle beside the Duo status strip).
- Key files: `ios/Runner/AppDelegate.swift`, `ios/Runner/Info.plist`, `lib/core/utils/adaptive_layout.dart`, `lib/widgets/adaptive_content_frame.dart`, `lib/main.dart`, `splash_screen.dart`, `home_app_bar.dart`, tests in `test/core/utils/`, `test/widgets/`, `test/features/onboarding/`.
- Back/close on the Duo: when the window is large (short side >= 600 pt, i.e. the OPENED Duo) and has a right-hand strip inset (>= 40 pt), `AdaptiveLayout.showsStripPanel`, and the route can pop (the closed outer screen gets none of this: no panel, no strip button, screens keep their own back button; content still clears the camera strip via SafeArea/`SideStripInset`), `AdaptiveContentFrame` shows one shared back (or close, for `/create-*`) button in that strip under the time/wifi indicators (offset 112 pt; an observed value, not an API), wired to go_router by `_RouterAwareFrame` in `main.dart`. Screens run full width under the strip, which is a translucent frosted panel (blur + 35% scaffold tint, absorbs touches) so it reads as glass, not a white slab; the inset stays in `MediaQuery` so SafeArea-aware screens stop before it (screens that ignore the safe area must pad their CONTENT, not their header/background, so the frost still has something to blur: `SideStripInset` for a widget, or add `MediaQuery.paddingOf(context).right` to scroll padding. Done for Events, request detail, profile, public profile, event detail, the create request/event forms and the home AI orb (`AuraFloatingOrb`); other screens may still run content under the panel). The frame keeps the same widget structure with or without a strip so the navigator keeps its state. A screen's top-right action can move into the strip below the back button by wrapping it in `SideStripAction` (done for the Events "+"; home, messages and discover header actions are not moved yet). `HideOnSideStrip` hides a screen's own button only while the shared back button is really shown (a route that cannot pop keeps its own). Screens hide their own top-left button by wrapping `leading:` in `HideOnSideStrip` (20 screens). `HideOnSideStrip` reads the window padding, not `MediaQuery`: `AppBar` wraps its leading in a `SafeArea` that consumes the inset. Not covered: X buttons inside dialogs and bottom sheets, and the back button in `public_profile_screen`'s body. New screens with their own back button should wrap it too.\n- Notes / gotchas: do NOT decide orientation in Dart on iOS: Flutter's `display` keeps reporting the screen the app launched on after a foldable opens. Launching on the closed outer screen locked portrait and iOS then kept a letterboxed 466x678 window on the inner screen; removing `UIRequiresFullScreen` (and the native rule) fixed that in the simulator (closed launch, then unfold to half-open and open). An earlier version capped content at 640 px with gutters; it was dropped because the owner wants edge to edge. Content is centred in the usable area beside the Duo status strip on purpose (the inset is not mirrored). A small step remains on the closed home screen where the pinned search header meets the header wash under the strip. Onboarding page 4 is clipped in landscape (fixed height). Wide cards now stretch fully on the inner screen; review per screen if some look too wide.

### 2026-11-25 — Pin Flutter 3.47.6 in the TestFlight workflow (#84)
- What changed: both Flutter setup steps in `testflight.yml` (analyze and build) now pin `flutter-version: "3.47.6"`, matching `dart.yml`.
- Key files: `.github/workflows/testflight.yml`.
- Notes / gotchas: TestFlight Upload #8 failed in `analyze` with 138 `deprecated_member_use` infos because the job used the moving `stable` channel (same cause as #73, which only fixed `dart.yml`). `app-store-release.yml` has no Flutter step. Bump the pin only together with the migration off `package:flutter/material.dart`.

### 2026-11-25 — Release workflow writes the RevenueCat iOS key into `.env`
- What changed: `testflight.yml` now adds `REVENUECAT_IOS_API_KEY` (from the GitHub secret of the same name) to `.env` in both jobs, so TestFlight and App Store builds have billing switched on.
- Key files: `.github/workflows/testflight.yml`.
- Notes / gotchas: needs the GitHub repository secret `REVENUECAT_IOS_API_KEY` (the public `appl_` SDK key). Without it the build gets an empty key and billing stays dormant. Android is not wired up yet.

### 2026-11-25 — Community Commitment banner mentions optional Pro
- What changed: the home "Community Commitment" banner text (`safetyDescription`, English and Hindi) now says requests and events are always free and that Pro is optional and only adds AI features.
- Key files: `lib/l10n/app_en.arb`, `lib/l10n/app_hi.arb`, `test/features/home/widgets/home_safety_banner_test.dart`.
- Notes / gotchas: "only adds AI features" is true today; if Pro ever gates other features (radius, request limits), update this text and the Commitment screen. The Hindi is a draft translation.

### 2026-11-25 — GCC national-day greetings: pushes and country-aware banner (#82)
- What changed: `send-holiday-notification` has a daily mode (`{"daily": true, "countryCodes": [...]}`) that finds today's holidays in each country's own time zone (data in `holidays.ts`) and pushes to `country_<CC>`; the India payload path is unchanged. Fixed-date greetings for UAE (Flag Day Nov 3, National Day Dec 2), Saudi (Founding Day Feb 22, National Day Sep 23), Qatar (Dec 18), Kuwait (Feb 25, Feb 26), Bahrain (Dec 16) and Oman (Nov 18), English title with Arabic message. The home banner is now data-driven and country-aware (India included, same dismiss key).
- Key files: `supabase/functions/send-holiday-notification/{index,holidays,holidays.test}.ts`, `supabase/holiday_notification_gcc_schedule.sql`, `lib/features/home/models/seasonal_greeting.dart`, `lib/features/home/presentation/widgets/seasonal_greeting_banner.dart`, `home_screen.dart`, tests in `test/features/home/`.
- Notes / gotchas: NOT deployed or scheduled yet. Steps: deploy the function, make sure the `HOLIDAY_NOTIFICATION_SECRET` function secret and the `holiday_notification_secret` vault secret exist, then run the GCC schedule SQL (two daily jobs, 09:00 local in UTC+4 and UTC+3). The holiday list exists twice (TypeScript for pushes, Dart for the banner); a Flutter test fails if they drift. Run the TS tests with `node --test supabase/functions/send-holiday-notification/holidays.test.ts`. Eid and other Hijri holidays and UAE Commemoration Day are deliberately not included. Dates should be checked against each country's official calendar.

### 2026-11-25 — GCC countries in the profile country dropdown (#81)
- What changed: the Edit Profile "Country / region" dropdown now also offers UAE, Saudi Arabia, Qatar, Kuwait, Bahrain and Oman. The list lives in one place (`supportedCountries`) and the dropdown is built from it.
- Key files: `lib/features/profile/models/supported_countries.dart`, `lib/features/profile/presentation/screens/edit_profile_screen.dart`, `test/features/profile/models/supported_countries_test.dart`.
- Notes / gotchas: no SQL change (`profiles.country_code` already accepts any two-letter code). Picking a country only subscribes the device to the `country_<CC>` FCM topic. National-day greetings (push cron job and the home banner) exist for India only, so GCC users get nothing yet: that needs per-country cron jobs and a country-aware home banner.

### 2026-11-25 — Subscriptions phase 3: paywall, upgrade prompts and quota hint (#80)
- What changed: new `/subscription` paywall (plans from the RevenueCat offering, trial price line, Restore, auto-renew disclosure, Terms/Privacy, Pro status with manage link; buy button pinned at the bottom). When the free AI quota runs out, the assistant shows a "See Pro plans" button, support chat offers an "Upgrade to Pro" chip, and the voice sheet opens an upgrade sheet; the home briefing still falls back silently. "CivicNet Pro" entry in Settings, and an "N of 10 free AI actions left" hint above the assistant input, backed by a read-only `get_ai_quota_status` RPC.
- Key files: `lib/features/subscription/` (`PaywallViewModel`, `PaywallScreen`), `lib/services/ai_quota_service.dart`, `lib/components/upgrade_prompt.dart`, `lib/components/ai_quota_hint.dart`, `lib/core/utils/paywall_launcher.dart`, `sql_scripts/subscriptions_quota_status.sql`, strings in `app_en.arb` / `app_hi.arb`, tests in `test/features/subscription`, `test/components`, `test/services/ai_quota_service_test.dart`, shared `test/helpers/fake_billing_client.dart`.
- Notes / gotchas: `get_ai_quota_status` is NOT applied yet (apply it by hand after `subscriptions_schema.sql`); until then the hint stays hidden. Plan titles and prices come from the store, so the paywall shows "Couldn't load the plans" until the RevenueCat offering resolves (needs the App Store products to be available). Support-chat and assistant quota messages are still hardcoded English like the rest of those view models. Pro-only feature limits (radius, active requests, assets) were deliberately left out. Needs a full rebuild, not a hot restart, because `purchases_flutter` is a native plugin.

### 2026-11-25 — Subscriptions phase 2: RevenueCat billing and entitlement sync (#78)
- What changed: new `SubscriptionService` (`purchases_flutter`) tracks Pro/trial state, syncs the RevenueCat user id with the Supabase user id on sign-in/out, and exposes plans, purchase and restore. It stays dormant until `REVENUECAT_IOS_API_KEY` / `REVENUECAT_ANDROID_API_KEY` are set. New `revenuecat-webhook` edge function maps RevenueCat events onto `subscriptions` via `apply_subscription_event` (ignores stale/duplicate events, anonymous users and other entitlements).
- Key files: `lib/services/subscription_service.dart`, `lib/services/startup_service.dart`, `supabase/functions/revenuecat-webhook/` (`mapping.ts` + `mapping.test.ts`), `sql_scripts/subscriptions_revenuecat.sql`, `test/services/subscription_service_test.dart`.
- Notes / gotchas: NOT deployed or configured yet. Needs App Store Connect / Play Console subscriptions (7-day intro offer, store-managed so it is once per account), a RevenueCat project with a `pro` entitlement, `supabase secrets set REVENUECAT_WEBHOOK_SECRET=...`, applying the SQL, deploying the function, and a RevenueCat webhook with header `Authorization: Bearer <secret>`. iOS also needs the In-App Purchase capability in Xcode. A normal CANCELLATION is ignored on purpose (access runs to EXPIRATION). Run the webhook tests with `node --test supabase/functions/revenuecat-webhook/mapping.test.ts`. Paywall UI and feature gates are phase 3.

### 2026-11-25 — Subscriptions phase 1: server-side AI proxy and quota (#74)
- What changed: all Gemini calls now go through the new `ai-proxy` Supabase edge function (JWT-verified, key kept as a function secret). Metered features (assistant chat, voice task, briefing, support chat) spend a monthly free quota via `consume_ai_quota`; embeddings, categorization and the assistant's search-query step stay unmetered so matching keeps working. `AiService` throws `AiQuotaExceededException` on HTTP 402 and rethrows it past its local fallbacks; callers show a friendly message (home briefing falls back to the local briefing).
- Key files: `lib/services/ai_gateway.dart`, `lib/services/ai_service.dart`, `supabase/functions/ai-proxy/`, `sql_scripts/subscriptions_schema.sql`, `sql_scripts/tests/subscriptions_quota_test.sql`, tests in `test/services/`.
- Notes / gotchas: SQL and the function are NOT deployed yet: apply the SQL by hand, run the SQL test on a dev DB, `supabase secrets set GEMINI_API_KEY=...`, deploy `ai-proxy`, ship the app, then rotate the old Gemini key (it is in older builds). The release workflow no longer writes `GEMINI_API_KEY` into `.env`; an old app build still needs the key until it is updated. No refund when Gemini fails after quota is spent, and the home briefing still spends 1 quota per day when it auto-loads (revisit with the paywall UI in phase 3). Billing (RevenueCat), paywall UI and feature gates are phases 2-3.

### 2026-11-25 — Pin Flutter version in CI (#73)
- What changed: `.github/workflows/dart.yml` now pins Flutter 3.47.6 instead of the moving `stable` channel.
- Key files: `.github/workflows/dart.yml`.
- Notes / gotchas: newer stable deprecates `package:flutter/material.dart` (use `material_ui`), which made `flutter analyze` fail with 129 infos. Migrating off the deprecated imports is a separate task; bump the pin only together with that migration.

### 2026-11-25 — Add CLAUDE.md codebase guide (#71)
- What changed: new `CLAUDE.md` documenting commands, startup flow, structure, services, routing, state management (GetX), AI matching, backend (SQL scripts, edge functions, Cloudflare proxy), CI, and gotchas.
- Key files: `CLAUDE.md`.
- Notes / gotchas: docs only. Records that `.env` is bundled as a Flutter asset (keys ship in the app) and that README/ARCHITECTURE disagree with the code on state management and `.env`; neither was changed here.
