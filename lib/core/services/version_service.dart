import 'dart:io';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:upgrader/upgrader.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../services/logger_service.dart';
import 'package:flutter/material.dart';

class VersionService {
  static const String _kLastNotifiedVersionKey = 'last_notified_version';

  static final Upgrader _upgrader = Upgrader(
    debugLogging: false,
    durationUntilAlertAgain: const Duration(days: 1),
  );

  static Upgrader get upgrader => _upgrader;

  /// Compares the current app version with the last version the user was notified about.
  /// Returns null if no update is needed, otherwise returns the current version string.
  static Future<String?> checkUpdateNeeded() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion =
          '${packageInfo.version}+${packageInfo.buildNumber}';

      final prefs = await SharedPreferences.getInstance();
      final lastNotifiedVersion = prefs.getString(_kLastNotifiedVersionKey);

      // New install: remember this version so the next update is detected.
      if (lastNotifiedVersion == null) {
        await prefs.setString(_kLastNotifiedVersionKey, currentVersion);
        return null;
      }

      if (shouldShowWhatsNew(
        last: lastNotifiedVersion,
        current: currentVersion,
      )) {
        logger.d(
          'Update detected: Old Version ($lastNotifiedVersion) -> New Version ($currentVersion)',
        );
        return currentVersion;
      }

      return null;
    } catch (e) {
      logger.e('Error checking version update', error: e);
      return null;
    }
  }

  /// Whether to show "What's New". A new install (nothing stored yet) never
  /// sees it, and a change of the build number alone does not count: only a
  /// new version number does.
  static bool shouldShowWhatsNew({String? last, required String current}) {
    if (last == null) return false;
    return last.split('+').first != current.split('+').first;
  }

  /// Checks if a new version is available on the Store (App Store / Play Store).
  /// Returns the new version string if available, otherwise null.
  static Future<String?> checkStoreUpdateAvailable() async {
    try {
      await _upgrader.initialize();
      final isAvailable = _upgrader.isUpdateAvailable();

      if (isAvailable) {
        final storeVersion = _upgrader.currentAppStoreVersion;
        logger.d(
          'Store Update Available: Current: ${_upgrader.currentInstalledVersion} -> Store: $storeVersion',
        );
        return storeVersion;
      }

      return null;
    } catch (e) {
      logger.e('Error checking store update', error: e);
      return null;
    }
  }

  /// Opens the store listing directly on App Store (iOS) or Google Play (Android).
  /// Falls back gracefully to the web URL if native store schemes cannot be opened (e.g. on Simulator).
  static Future<bool> openStore() async {
    try {
      final isIos = Platform.isIOS;
      final nativeUri = isIos
          ? Uri.parse('itms-apps://itunes.apple.com/app/id6761416586')
          : Uri.parse('market://details?id=com.sufyankamil.communityNet');

      final webUri = isIos
          ? Uri.parse('https://apps.apple.com/app/id6761416586')
          : Uri.parse(
              'https://play.google.com/store/apps/details?id=com.sufyankamil.communityNet',
            );

      // 1. Try launching native store application scheme
      if (await canLaunchUrl(nativeUri)) {
        final launched = await launchUrl(
          nativeUri,
          mode: LaunchMode.externalApplication,
        );
        if (launched) return true;
      }

      // 2. Try launching upgrader's resolved listing URL
      final listingUrl = _upgrader.currentAppStoreListingURL;
      if (listingUrl != null && listingUrl.isNotEmpty) {
        final uri = Uri.parse(listingUrl);
        if (await canLaunchUrl(uri)) {
          final launched = await launchUrl(
            uri,
            mode: LaunchMode.externalApplication,
          );
          if (launched) return true;
        }
      }

      // 3. Fallback to HTTPS web browser (works reliably on Simulator and all devices)
      if (await canLaunchUrl(webUri)) {
        return await launchUrl(webUri, mode: LaunchMode.externalApplication);
      }

      return false;
    } catch (e) {
      logger.e('Error opening app store listing', error: e);
      return false;
    }
  }

  /// Marks the current version as "notified" in persistent storage.
  static Future<void> markAsNotified() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final currentVersion =
          '${packageInfo.version}+${packageInfo.buildNumber}';

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kLastNotifiedVersionKey, currentVersion);
      logger.d('Version $currentVersion marked as notified.');
    } catch (e) {
      logger.e('Error marking version as notified', error: e);
    }
  }

  /// Returns the full version string (e.g. "1.1.5+46") for display.
  static Future<String> getFullVersionString() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      return '${packageInfo.version}+${packageInfo.buildNumber}';
    } catch (e) {
      return '1.0.0';
    }
  }
}

class UpdateNote {
  final String title;
  final String description;
  final IconData icon;

  UpdateNote({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class AppUpdates {
  static List<UpdateNote> get currentUpdates => [
    UpdateNote(
      title: 'CivicNet Pro',
      description:
          "Try Pro free for 7 days for more AI help. Requests and events stay free for everyone.",
      icon: Icons.workspace_premium_rounded,
    ),
    UpdateNote(
      title: 'Greetings for the Gulf',
      description:
          "National Day greetings now show for the UAE, Saudi Arabia, Qatar, Kuwait, Bahrain and Oman. Pick your country in Edit Profile.",
      icon: Icons.celebration_rounded,
    ),
    UpdateNote(
      title: 'Easier on the eyes',
      description:
          "Dark mode is lighter, with clearer cards, so it is easier to read and move around.",
      icon: Icons.dark_mode_rounded,
    ),
  ];
}
