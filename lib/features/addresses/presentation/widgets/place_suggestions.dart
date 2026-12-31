import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/errors/app_exception.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/providers.dart';
import '../../../../core/widgets/wh_card.dart';
import '../../domain/repositories/address_repository.dart';

/// Google's suggestions under a field of an address abroad, where there is no
/// CEP. Without a key in the API nothing shows and the field is typed by hand.
class PlaceSuggestions extends ConsumerStatefulWidget {
  const PlaceSuggestions({
    super.key,
    required this.kind,
    required this.country,
    required this.typed,
    this.near = '',
    required this.onPlace,
  });

  /// `postal_code` or `address`.
  final String kind;
  final String country;

  /// What the person typed (not what a suggestion filled in); empty closes the list.
  final String typed;

  /// City already known, to narrow the search.
  final String near;
  final ValueChanged<Place> onPlace;

  @override
  ConsumerState<PlaceSuggestions> createState() => _PlaceSuggestionsState();
}

class _PlaceSuggestionsState extends ConsumerState<PlaceSuggestions> {
  Timer? _debounce;
  List<PlaceSuggestion> _found = const [];
  bool _picking = false;
  // Google bills the searches of one address together, from typing to picking.
  String _session = ApiClient.idempotencyKey();

  @override
  void didUpdateWidget(PlaceSuggestions old) {
    super.didUpdateWidget(old);
    if (old.typed == widget.typed) return;
    _debounce?.cancel();
    final typed = widget.typed.trim();
    if (typed.length < 3) {
      _found = const [];
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(typed));
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> _search(String typed) async {
    List<PlaceSuggestion> found;
    try {
      found = await ref.read(addressRepositoryProvider).suggestPlaces(
            country: widget.country,
            kind: widget.kind,
            query: [typed, if (widget.near.isNotEmpty) widget.near].join(', '),
            session: _session,
          );
    } on AppException {
      found = const []; // the fields can still be typed
    }
    // A slower answer to an older text is dropped.
    if (mounted && widget.typed.trim() == typed) setState(() => _found = found);
  }

  Future<void> _pick(PlaceSuggestion suggestion) async {
    setState(() => _picking = true);
    try {
      final place = await ref.read(addressRepositoryProvider).getPlace(suggestion.id, _session);
      if (!mounted) return;
      _found = const [];
      widget.onPlace(place);
    } on AppException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      _session = ApiClient.idempotencyKey();
      if (mounted) setState(() => _picking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_found.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: WHCard(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final s in _found)
              ListTile(dense: true, enabled: !_picking, title: Text(s.text), onTap: () => _pick(s)),
            // Google asks for its name next to the suggestions.
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: Text('Google Maps', textAlign: TextAlign.end, style: Theme.of(context).textTheme.labelSmall),
            ),
          ],
        ),
      ),
    );
  }
}
