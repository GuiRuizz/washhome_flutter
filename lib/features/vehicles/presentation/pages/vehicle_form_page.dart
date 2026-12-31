import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/utils/masks.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../services/presentation/catalog_controller.dart';
import '../vehicles_controller.dart';
import '../widgets/vehicle_color_field.dart';

class VehicleFormPage extends ConsumerStatefulWidget {
  const VehicleFormPage({super.key, this.vehicleId});

  final String? vehicleId;

  @override
  ConsumerState<VehicleFormPage> createState() => _VehicleFormPageState();
}

class _VehicleFormPageState extends ConsumerState<VehicleFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _brand = TextEditingController();
  final _model = TextEditingController();
  VehicleColor? _color;
  final _plate = TextEditingController();
  VehicleType _type = VehicleType.hatch;
  bool _isPrimary = false;
  bool _saving = false;
  bool _initialized = false;

  @override
  void dispose() {
    _brand.dispose();
    _model.dispose();
    _plate.dispose();
    super.dispose();
  }

  void _prefill(Vehicle? vehicle) {
    if (_initialized) return;
    _initialized = true;
    if (vehicle == null) return;
    _brand.text = vehicle.brand;
    _model.text = vehicle.model;
    _color = (name: vehicle.color, hex: vehicle.colorHex.isEmpty ? hexForName(vehicle.color) : vehicle.colorHex);
    _plate.text = vehicle.plate;
    _type = vehicle.type;
    _isPrimary = vehicle.isPrimary;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final vehicle = Vehicle(
      id: widget.vehicleId ?? '',
      brand: _brand.text.trim(),
      model: _model.text.trim(),
      color: _color!.name,
      colorHex: _color!.hex,
      plate: _plate.text.toUpperCase(),
      type: _type,
      isPrimary: _isPrimary,
    );
    final controller = ref.read(vehiclesControllerProvider.notifier);
    final result = widget.vehicleId == null
        ? controller.add(vehicle)
        : controller.updateVehicle(vehicle);
    await result;
    if (!mounted) return;
    setState(() => _saving = false);
    final error = ref.read(vehiclesControllerProvider).error;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
      return;
    }
    context.canPop() ? context.pop() : context.go('/vehicles');
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = ref.watch(vehiclesControllerProvider).value ?? const <Vehicle>[];
    Vehicle? existing;
    if (widget.vehicleId != null) {
      for (final vehicle in vehicles) {
        if (vehicle.id == widget.vehicleId) {
          existing = vehicle;
          break;
        }
      }
    }
    _prefill(existing);
    // Other countries have their own plate formats.
    final abroad = (ref.watch(countriesProvider).value?.length ?? 1) > 1;

    return Scaffold(
      appBar: WHAppBar(title: widget.vehicleId == null ? 'Novo veículo' : 'Editar veículo'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                WHTextField(
                  label: 'Marca',
                  hint: 'Ex.: Honda',
                  controller: _brand,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => Validators.required(value, 'marca'),
                ),
                const SizedBox(height: 16),
                WHTextField(
                  label: 'Modelo',
                  hint: 'Ex.: Civic',
                  controller: _model,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => Validators.required(value, 'modelo'),
                ),
                const SizedBox(height: 16),
                VehicleColorField(
                  value: _color,
                  extra: [
                    for (final v in vehicles)
                      (name: v.color, hex: v.colorHex.isEmpty ? hexForName(v.color) : v.colorHex),
                  ],
                  onChanged: (color) => setState(() => _color = color),
                ),
                const SizedBox(height: 16),
                WHTextField(
                  label: 'Placa',
                  hint: abroad ? null : 'ABC-1234 ou ABC1D23',
                  controller: _plate,
                  inputFormatters: [abroad ? LengthLimitingTextInputFormatter(12) : Masks.plate],
                  textCapitalization: TextCapitalization.characters,
                  validator: abroad ? (value) => Validators.required(value, 'placa') : Validators.plate,
                ),
                const SizedBox(height: 20),
                DropdownButtonFormField<VehicleType>(
                  initialValue: _type,
                  decoration: const InputDecoration(labelText: 'Tipo de veículo'),
                  items: [
                    for (final type in VehicleType.values)
                      DropdownMenuItem(value: type, child: Text(type.label)),
                  ],
                  onChanged: (value) => setState(() => _type = value ?? VehicleType.hatch),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Definir como veículo principal'),
                  subtitle: const Text('Será usado como padrão nos pedidos'),
                  value: _isPrimary,
                  onChanged: (value) => setState(() => _isPrimary = value),
                ),
                const SizedBox(height: 32),
                WHButton(label: 'Salvar veículo', onPressed: _save, loading: _saving),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
