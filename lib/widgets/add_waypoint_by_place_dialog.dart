import 'dart:async';

import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';

import '../l10n/enum_l10n.dart';
import '../l10n/l10n.dart';
import '../models/gpx_models.dart';
import '../providers/gpx_provider.dart';
import '../services/place_search_service.dart';
import '../utils/theme.dart';

/// Opens the "add waypoint by place" dialog: the user types a place or
/// POI name, picks it from Mapy.com's suggestions, and the waypoint
/// lands on the surveyed coordinates of that place.
///
/// This is the accurate counterpart to the by-km dialog. Adding by km
/// trusts the organiser's published distance, which drifts by hundreds
/// of meters when the route was traced badly; searching by name puts
/// the waypoint exactly on the real feature and derives the distance
/// from the track instead.
///
/// [mapCenter] biases the search so results come back near where the
/// user is already looking — panning the map re-targets the search.
Future<void> showAddWaypointByPlaceDialog(
  BuildContext context,
  GpxProvider provider, {
  required LatLng mapCenter,
  PlaceSearchService? service,
}) async {
  final l10n = context.l10n;
  final search = service ?? PlaceSearchService();
  if (!search.isConfigured) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.wptAddByPlaceNoKey),
        backgroundColor: const Color(0xFFF59E0B),
      ),
    );
    return;
  }

  await showDialog<void>(
    context: context,
    builder: (ctx) => _PlaceSearchDialog(
      provider: provider,
      service: search,
      mapCenter: mapCenter,
    ),
  );
  // Only close a client this function owns; an injected one belongs to
  // the caller (tests reuse it across dialogs).
  if (service == null) search.dispose();
}

class _PlaceSearchDialog extends StatefulWidget {
  const _PlaceSearchDialog({
    required this.provider,
    required this.service,
    required this.mapCenter,
  });

  final GpxProvider provider;
  final PlaceSearchService service;
  final LatLng mapCenter;

  @override
  State<_PlaceSearchDialog> createState() => _PlaceSearchDialogState();
}

class _PlaceSearchDialogState extends State<_PlaceSearchDialog> {
  /// Idle gap before a query is sent. Every keystroke would otherwise
  /// cost a request, and Mapy meters the key.
  static const Duration _debounce = Duration(milliseconds: 300);

  final TextEditingController _queryController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _cutoffController = TextEditingController();

  Timer? _debounceTimer;
  List<PlaceSuggestion> _results = const [];
  PlaceSuggestion? _selected;
  bool _loading = false;
  String? _error;

  /// Guards against an earlier, slower response overwriting the results
  /// of a later query.
  int _requestId = 0;

  WaypointType _selectedType = WaypointType.aidStation;

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _queryController.dispose();
    _nameController.dispose();
    _cutoffController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounceTimer?.cancel();
    if (value.trim().isEmpty) {
      setState(() {
        _results = const [];
        _error = null;
        _loading = false;
      });
      return;
    }
    setState(() => _loading = true);
    _debounceTimer = Timer(_debounce, () => _runSearch(value));
  }

  Future<void> _runSearch(String query) async {
    final id = ++_requestId;
    try {
      final results = await widget.service.search(
        query,
        near: widget.mapCenter,
        lang: context.l10n.localeName,
      );
      if (!mounted || id != _requestId) return;
      setState(() {
        _results = results;
        _loading = false;
        _error = null;
      });
    } on PlaceSearchException catch (e) {
      if (!mounted || id != _requestId) return;
      setState(() {
        _results = const [];
        _loading = false;
        _error = e.message;
      });
    }
  }

  void _select(PlaceSuggestion suggestion) {
    setState(() {
      _selected = suggestion;
      // Prefill the name from the place so the common case is one tap,
      // but leave it editable — "Studánka Kinská" may want to read
      // "Aid 3" on the runner's watch.
      if (_nameController.text.trim().isEmpty) {
        _nameController.text = suggestion.name;
      }
    });
  }

  void _confirm() {
    final selected = _selected;
    if (selected == null) return;
    final name = _nameController.text.trim();
    final cutoff = _cutoffController.text.trim();
    widget.provider.addWaypointAtPlace(
      selected.position,
      name: name.isEmpty ? selected.name : name,
      type: _selectedType,
      cutoff: cutoff.isEmpty ? null : cutoff,
      description: selected.location.isEmpty ? null : selected.location,
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = _selected;
    final info = selected == null
        ? null
        : widget.provider.trackInfoForPosition(selected.position);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(
        l10n.wptAddByPlaceTitle,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.wptAddByPlaceHelp,
                style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _queryController,
                autofocus: true,
                onChanged: _onQueryChanged,
                decoration: InputDecoration(
                  labelText: l10n.wptPlaceQueryLabel,
                  hintText: l10n.wptPlaceQueryHint,
                  prefixIcon: const Icon(Icons.search, size: 20),
                  suffixIcon: _loading
                      ? const Padding(
                          padding: EdgeInsets.all(12),
                          child: SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        )
                      : null,
                ),
              ),
              const SizedBox(height: 8),
              _buildResults(l10n),
              if (selected != null) ...[
                const Divider(height: 24),
                _buildSelectedSummary(l10n, selected, info),
                const SizedBox(height: 12),
                TextField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: l10n.wptNameOptionalLabel,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _cutoffController,
                  decoration: InputDecoration(
                    labelText: l10n.wptCutoffLabel,
                    hintText: l10n.wptCutoffHint,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.wptTypeLabel,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: WaypointType.values.map((type) {
                    return FilterChip(
                      selected: type == _selectedType,
                      label: Text(type.localizedLabel(l10n)),
                      onSelected: (_) => setState(() => _selectedType = type),
                    );
                  }).toList(),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(
          onPressed: selected == null ? null : _confirm,
          child: Text(l10n.commonAdd),
        ),
      ],
    );
  }

  Widget _buildResults(AppLocalizations l10n) {
    if (_error != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          _error!,
          style: const TextStyle(fontSize: 12, color: Color(0xFFDC2626)),
        ),
      );
    }
    if (_results.isEmpty) {
      if (_loading || _queryController.text.trim().isEmpty) {
        return const SizedBox.shrink();
      }
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text(
          l10n.wptPlaceNoResults,
          style: TextStyle(fontSize: 12, color: AppTheme.textSecondary),
        ),
      );
    }
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 240),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _results.length,
        itemBuilder: (context, index) {
          final suggestion = _results[index];
          final info = widget.provider.trackInfoForPosition(
            suggestion.position,
          );
          return _SuggestionTile(
            suggestion: suggestion,
            info: info,
            selected: identical(suggestion, _selected),
            onTap: () => _select(suggestion),
          );
        },
      ),
    );
  }

  Widget _buildSelectedSummary(
    AppLocalizations l10n,
    PlaceSuggestion selected,
    WaypointTrackInfo? info,
  ) {
    if (info == null) {
      // No track loaded — the waypoint still lands on the real place.
      return Text(
        selected.name,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      );
    }
    final km = (info.distance / 1000).toStringAsFixed(2);
    if (info.onTrack) {
      return Row(
        children: [
          const Icon(Icons.check_circle, size: 16, color: Color(0xFF16A34A)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l10n.wptPlaceSnapped(km),
              style: const TextStyle(fontSize: 12),
            ),
          ),
        ],
      );
    }
    // Off-track: say so plainly. The waypoint keeps the real coordinates
    // rather than being dragged onto the route, so the user can decide
    // whether a detour that long is one they actually want.
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFEF3C7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.warning_amber, size: 16, color: Color(0xFFB45309)),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              l10n.wptPlaceOffTrack(
                info.offsetMeters.round().toString(),
                km,
              ),
              style: const TextStyle(fontSize: 12, color: Color(0xFF92400E)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  const _SuggestionTile({
    required this.suggestion,
    required this.info,
    required this.selected,
    required this.onTap,
  });

  final PlaceSuggestion suggestion;
  final WaypointTrackInfo? info;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final subtitleParts = <String>[
      if (suggestion.label.isNotEmpty) suggestion.label,
      if (suggestion.location.isNotEmpty) suggestion.location,
    ];
    final trackInfo = info;
    return ListTile(
      dense: true,
      selected: selected,
      onTap: onTap,
      leading: Icon(
        suggestion.isPoi ? Icons.place : Icons.location_city,
        size: 18,
        color: suggestion.isPoi
            ? AppTheme.textSecondary
            : const Color(0xFF94A3B8),
      ),
      title: Text(
        suggestion.name,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: subtitleParts.isEmpty
          ? null
          : Text(
              subtitleParts.join(' · '),
              style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
              overflow: TextOverflow.ellipsis,
            ),
      trailing: trackInfo == null
          ? null
          : Text(
              trackInfo.onTrack
                  ? '${(trackInfo.distance / 1000).toStringAsFixed(1)} km'
                  : '+${trackInfo.offsetMeters.round()} m',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: trackInfo.onTrack
                    ? const Color(0xFF16A34A)
                    : const Color(0xFFB45309),
              ),
            ),
    );
  }
}
