import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/config/feature_flags.dart';
import '../../../../l10n/app_localizations.dart';

/// Settings row that opens the Emergency SOS page (`/sos`). Hidden unless SOS
/// is switched on (`SOS_ENABLED=true`). Settings only knows the route, not the
/// SOS feature, so the features stay decoupled.
class SettingsSosTile extends StatelessWidget {
  const SettingsSosTile({super.key, bool? enabled}) : _enabled = enabled;

  final bool? _enabled;

  @override
  Widget build(BuildContext context) {
    if (!(_enabled ?? FeatureFlags.sosEnabled)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: ListTile(
        leading: Icon(Icons.sos_rounded, size: 28, color: Colors.red[700]),
        title: Text(
          l10n.settingsSosTitle,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(l10n.settingsSosSubtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.push('/sos'),
      ),
    );
  }
}
