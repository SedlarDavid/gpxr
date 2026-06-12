import 'package:flutter/material.dart';
import '../l10n/enum_l10n.dart';
import '../l10n/l10n.dart';
import '../models/gpx_models.dart';
import '../providers/gpx_provider.dart';
import '../utils/theme.dart';

/// Opens the "add waypoint by km" dialog and, on confirm, drops the
/// waypoint onto the track at the requested distance via
/// [GpxProvider.addWaypointAtDistance]. Used from the toolbar drawer
/// AND from the waypoint-list empty state so the feature is reachable
/// without hunting in menus.
Future<void> showAddWaypointByDistanceDialog(
  BuildContext context,
  GpxProvider provider,
) async {
  final l10n = context.l10n;
  final profile = provider.elevationProfile();
  if (profile.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.wptAddByKmNoTrack),
        backgroundColor: const Color(0xFFF59E0B),
      ),
    );
    return;
  }
  final totalKm = profile.totalDistance / 1000;
  final kmController = TextEditingController();
  final nameController = TextEditingController();
  final cutoffController = TextEditingController();
  WaypointType selectedType = WaypointType.aidStation;

  final saved = await showDialog<bool>(
    context: context,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setDialogState) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          l10n.wptAddByKmTitle,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        content: SizedBox(
          width: 360,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wptAddByKmTrackLength(totalKm.toStringAsFixed(2)),
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: kmController,
                autofocus: true,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: l10n.wptDistanceLabel,
                  hintText: l10n.wptDistanceHint,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: l10n.wptNameOptionalLabel,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: cutoffController,
                decoration: InputDecoration(
                  labelText: l10n.wptCutoffLabel,
                  hintText: l10n.wptCutoffHint,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.wptTypeLabel,
                style: Theme.of(ctx).textTheme.labelMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: WaypointType.values.map((type) {
                  final isActive = type == selectedType;
                  return FilterChip(
                    selected: isActive,
                    label: Text(type.localizedLabel(l10n)),
                    onSelected: (_) =>
                        setDialogState(() => selectedType = type),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.commonAdd),
          ),
        ],
      ),
    ),
  );
  if (saved != true) return;
  final km = double.tryParse(kmController.text.replaceAll(',', '.'));
  if (km == null) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.errorInvalidDistanceKm)));
    }
    return;
  }
  final cutoff = cutoffController.text.trim();
  provider.addWaypointAtDistance(
    km * 1000,
    name: nameController.text.trim().isEmpty
        ? null
        : nameController.text.trim(),
    type: selectedType,
    cutoff: cutoff.isEmpty ? null : cutoff,
  );
}
