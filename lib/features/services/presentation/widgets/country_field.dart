import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/countries.dart';
import '../catalog_controller.dart';

/// Countries where washes are on sale; nothing while there is only one to pick.
/// [value] is always listed, even when its country was switched off.
class CountryField extends ConsumerWidget {
  const CountryField({
    super.key,
    required this.value,
    required this.onChanged,
    this.label = 'País',
    this.hint,
    this.padding = EdgeInsets.zero,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final String label;
  final String? hint;

  /// Around the field, only when it shows.
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final codes = {value, ...?ref.watch(countriesProvider).value}.toList()
      ..sort((a, b) => countryName(a).compareTo(countryName(b)));
    if (codes.length < 2) return const SizedBox.shrink();
    return Padding(
      padding: padding,
      child: DropdownButtonFormField<String>(
        key: ValueKey(value),
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(labelText: label, helperText: hint, helperMaxLines: 3),
        items: [for (final code in codes) DropdownMenuItem(value: code, child: Text(countryName(code)))],
        onChanged: (code) {
          if (code != null && code != value) onChanged(code);
        },
      ),
    );
  }
}
