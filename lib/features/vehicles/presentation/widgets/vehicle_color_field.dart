import 'package:flutter/material.dart';

typedef VehicleColor = ({String name, String hex});

/// Same list as VEHICLE_COLORS in washhome_react (service-car/paint.ts).
const vehicleColors = <VehicleColor>[
  (name: 'Preto', hex: '#15181c'),
  (name: 'Branco', hex: '#f1f3f5'),
  (name: 'Prata', hex: '#b4bcc4'),
  (name: 'Grafite', hex: '#474e56'),
  (name: 'Cinza', hex: '#7d858d'),
  (name: 'Vermelho', hex: '#c01822'),
  (name: 'Vinho', hex: '#5d1020'),
  (name: 'Azul', hex: '#1d5fa6'),
  (name: 'Azul-marinho', hex: '#12305a'),
  (name: 'Verde', hex: '#1f6b45'),
  (name: 'Amarelo', hex: '#f0b90b'),
  (name: 'Laranja', hex: '#e8681a'),
  (name: 'Dourado', hex: '#b8964a'),
  (name: 'Bege', hex: '#cdbb9a'),
  (name: 'Marrom', hex: '#5b3d2a'),
  (name: 'Roxo', hex: '#5b3a8c'),
  (name: 'Rosa', hex: '#d9679a'),
];

Color colorFromHex(String hex) =>
    Color(0xFF000000 | (int.tryParse(hex.replaceFirst('#', ''), radix: 16) ?? 0x7d858d));

String hexFromColor(Color color) =>
    '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

/// Preset hex for a name typed before the dropdown existed; grey when unknown.
String hexForName(String name) =>
    vehicleColors.where((c) => c.name.toLowerCase() == name.trim().toLowerCase()).firstOrNull?.hex ??
    '#7d858d';

const _newColor = '__new';

/// Colour dropdown: presets, the customer's own colours ([extra]) and "Nova cor" with a palette.
class VehicleColorField extends StatefulWidget {
  const VehicleColorField({super.key, required this.value, required this.onChanged, this.extra = const []});

  final VehicleColor? value;
  final ValueChanged<VehicleColor> onChanged;
  final List<VehicleColor> extra;

  @override
  State<VehicleColorField> createState() => _VehicleColorFieldState();
}

class _VehicleColorFieldState extends State<VehicleColorField> {
  // Bumped to rebuild the dropdown when "Nova cor" is cancelled.
  int _version = 0;

  List<VehicleColor> get _options {
    final list = [...vehicleColors];
    for (final c in [...widget.extra, ?widget.value]) {
      if (c.name.isNotEmpty && !list.any((o) => o.name.toLowerCase() == c.name.toLowerCase())) list.add(c);
    }
    return list;
  }

  Future<void> _pick(String? name) async {
    if (name == _newColor) {
      final created = await showDialog<VehicleColor>(
        context: context,
        builder: (_) => _NewColorDialog(initialHex: widget.value?.hex ?? '#1d5fa6'),
      );
      if (created != null) widget.onChanged(created);
      setState(() => _version++);
      return;
    }
    final picked = _options.where((o) => o.name == name).firstOrNull;
    if (picked != null) widget.onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      key: ValueKey('${widget.value?.name}-$_version'),
      initialValue: widget.value?.name,
      isExpanded: true,
      decoration: const InputDecoration(labelText: 'Cor'),
      hint: const Text('Selecione a cor'),
      validator: (value) => value == null || value == _newColor ? 'Informe a cor' : null,
      items: [
        for (final c in _options)
          DropdownMenuItem(
            value: c.name,
            child: Row(children: [_Swatch(colorFromHex(c.hex)), const SizedBox(width: 12), Text(c.name)]),
          ),
        const DropdownMenuItem(
          value: _newColor,
          child: Row(children: [Icon(Icons.add, size: 22), SizedBox(width: 12), Text('Nova cor')]),
        ),
      ],
      onChanged: _pick,
    );
  }
}

class _NewColorDialog extends StatefulWidget {
  const _NewColorDialog({required this.initialHex});

  final String initialHex;

  @override
  State<_NewColorDialog> createState() => _NewColorDialogState();
}

class _NewColorDialogState extends State<_NewColorDialog> {
  final _name = TextEditingController();
  late Color _color = colorFromHex(widget.initialHex);
  String? _error;

  // 12 hues x 5 shades, plus a grey row.
  static final _palette = [
    for (var shade = 0; shade < 5; shade++)
      for (var hue = 0; hue < 12; hue++) HSLColor.fromAHSL(1, hue * 30.0, 0.7, 0.2 + shade * 0.15).toColor(),
    for (var i = 0; i < 12; i++) HSLColor.fromAHSL(1, 0, 0, i / 11).toColor(),
  ];

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _save() {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _error = 'Informe o nome da cor');
    Navigator.pop<VehicleColor>(context, (name: name, hex: hexFromColor(_color)));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Nova cor'),
      content: SizedBox(
        width: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            GridView.count(
              crossAxisCount: 12,
              shrinkWrap: true,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
              children: [
                for (final c in _palette)
                  Semantics(
                    button: true,
                    selected: c == _color,
                    label: hexFromColor(c),
                    child: GestureDetector(
                      onTap: () => setState(() => _color = c),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: c,
                          borderRadius: BorderRadius.circular(4),
                          border: c == _color ? Border.all(width: 2.5, color: Theme.of(context).colorScheme.primary) : null,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _Swatch(_color, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _name,
                    maxLength: 40,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(labelText: 'Nome da cor', hintText: 'Azul Tiffany', errorText: _error),
                    onSubmitted: (_) => _save(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        FilledButton(onPressed: _save, child: const Text('Usar cor')),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch(this.color, {this.size = 22});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Theme.of(context).dividerColor),
        ),
      );
}
