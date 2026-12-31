import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart' as latlng;
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/providers.dart';
import '../../../../core/utils/countries.dart';
import '../../../../core/utils/masks.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/wh_app_bar.dart';
import '../../../../core/widgets/wh_button.dart';
import '../../../../core/widgets/wh_text_field.dart';
import '../../../services/presentation/widgets/country_field.dart';
import '../addresses_controller.dart';
import '../../domain/repositories/address_repository.dart';
import '../widgets/map_picker.dart';
import '../widgets/place_suggestions.dart';

class AddressFormPage extends ConsumerStatefulWidget {
  const AddressFormPage({super.key, this.addressId, this.returnTo});

  final String? addressId;
  /// Page that opened the form (e.g. the store checkout): go back there after saving.
  final String? returnTo;

  @override
  ConsumerState<AddressFormPage> createState() => _AddressFormPageState();
}

class _AddressFormPageState extends ConsumerState<AddressFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _label = TextEditingController();
  final _zip = TextEditingController();
  final _street = TextEditingController();
  final _number = TextEditingController();
  final _complement = TextEditingController();
  final _district = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();
  final _notes = TextEditingController();

  AddressKind _kind = AddressKind.home;
  bool _hasWaterAndPower = true;
  double _lat = -23.5896;
  double _lng = -46.6357;
  bool _saving = false;
  bool _lookingUpCep = false;
  bool _initialized = false;
  String _country = baseCountry;
  /// False while the pin is still where the form put it, not on this address.
  bool _placed = false;

  /// Typed by the person in the fields that search abroad.
  String _typedZip = '';
  String _typedStreet = '';

  bool get _brazil => _country == baseCountry;

  @override
  void dispose() {
    _label.dispose();
    _zip.dispose();
    _street.dispose();
    _number.dispose();
    _complement.dispose();
    _district.dispose();
    _city.dispose();
    _state.dispose();
    _notes.dispose();
    super.dispose();
  }

  void _prefill(Address? address) {
    if (_initialized) return;
    _initialized = true;
    if (address == null) return;
    _label.text = address.label;
    _zip.text = address.zip;
    _street.text = address.street;
    _number.text = address.number;
    _complement.text = address.complement ?? '';
    _district.text = address.district;
    _city.text = address.city;
    _state.text = address.state;
    _notes.text = address.notes ?? '';
    _kind = address.kind;
    _hasWaterAndPower = address.hasWaterAndPower;
    _lat = address.lat;
    _lng = address.lng;
    _country = address.country;
    _placed = true;
  }

  void _changeCountry(String code) => setState(() {
        _country = code;
        _placed = false;
        _zip.clear();
        _state.clear();
        _typedZip = _typedStreet = '';
      });

  /// A postal code fills the city; a street address fills everything.
  void _fillPlace(Place p) => setState(() {
        void fill(TextEditingController field, String value) {
          if (value.isNotEmpty) field.text = value;
        }

        fill(_street, p.street);
        fill(_number, p.number);
        fill(_city, p.city);
        fill(_state, p.state);
        fill(_zip, p.zip);
        if (p.street.isNotEmpty) _district.text = p.district;
        _typedZip = _typedStreet = '';
        _lat = p.lat;
        _lng = p.lng;
        // The middle of a postal code is not the address yet.
        _placed = p.street.isNotEmpty && p.number.isNotEmpty;
      });

  /// Abroad there is no CEP to check: put the pin on the typed address.
  Future<bool> _findOnMap() async {
    try {
      final found = await Geocoding().locationFromAddress(
        '${_number.text} ${_street.text}, ${_city.text}, ${_state.text} ${_zip.text}, ${countryName(_country)}',
      );
      if (found.isEmpty) return false;
      _lat = found.first.latitude;
      _lng = found.first.longitude;
      return _placed = true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _lookupCep() async {
    if (_zip.text.replaceAll(RegExp(r'\D'), '').length != 8) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um CEP com 8 dígitos')),
      );
      return;
    }
    setState(() => _lookingUpCep = true);
    try {
      final info = await ref.read(addressRepositoryProvider).lookupCep(_zip.text);
      if (!mounted) return;
      setState(() {
        _street.text = info.street;
        _district.text = info.district;
        _city.text = info.city;
        _state.text = info.state;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => _lookingUpCep = false);
    }
  }

  Future<void> _useCurrentLocation() async {
    try {
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        throw const LocationServiceDisabledException();
      }
      final position = await Geolocator.getCurrentPosition();
      final geocoding = Geocoding();
      final placemarks = await geocoding.placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (!mounted) return;
      setState(() {
        _placed = true;
        _lat = position.latitude;
        _lng = position.longitude;
        if (placemarks.isNotEmpty) {
          final place = placemarks.first;
          if (_street.text.isEmpty) _street.text = place.street ?? '';
          if (_district.text.isEmpty) _district.text = place.subLocality ?? '';
          if (_city.text.isEmpty) _city.text = place.locality ?? '';
          if (_state.text.isEmpty) _state.text = place.administrativeArea ?? '';
          if (_zip.text.isEmpty) _zip.text = place.postalCode ?? '';
        }
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Localização atual preenchida')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível acessar sua localização. Use o mapa.'),
        ),
      );
    }
  }

  Future<void> _openMap() async {
    final result = await Navigator.of(context).push<latlng.LatLng>(
      MaterialPageRoute(
        builder: (context) => Scaffold(
          appBar: WHAppBar(title: 'Selecionar no mapa'),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Expanded(
                    child: MapPicker(
                      initial: latlng.LatLng(_lat, _lng),
                      onChanged: (point) => Navigator.of(context).pop(point),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    if (result != null && mounted) {
      setState(() {
        _placed = true;
        _lat = result.latitude;
        _lng = result.longitude;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    // Or the Washers would be sent to São Paulo.
    if (!_brazil && !_placed && !await _findOnMap()) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não achamos este endereço no mapa. Marque o ponto em "Escolher no mapa".')),
      );
      return;
    }
    final address = Address(
      id: widget.addressId ?? '',
      label: _label.text.trim(),
      kind: _kind,
      street: _street.text.trim(),
      number: _number.text.trim(),
      complement: _complement.text.trim().isEmpty ? null : _complement.text.trim(),
      district: _district.text.trim(),
      city: _city.text.trim(),
      state: _brazil ? _state.text.trim().toUpperCase() : _state.text.trim(),
      zip: _zip.text.trim(),
      lat: _lat,
      lng: _lng,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      hasWaterAndPower: _hasWaterAndPower,
      country: _country,
    );
    final controller = ref.read(addressesControllerProvider.notifier);
    await (widget.addressId == null
        ? controller.add(address)
        : controller.updateAddress(address));
    if (!mounted) return;
    setState(() => _saving = false);
    final error = ref.read(addressesControllerProvider).error;
    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.toString())));
      return;
    }
    final returnTo = widget.returnTo;
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(returnTo ?? '/addresses');
    }
  }

  @override
  Widget build(BuildContext context) {
    final addresses = ref.watch(addressesControllerProvider).value ?? const <Address>[];
    Address? existing;
    if (widget.addressId != null) {
      for (final address in addresses) {
        if (address.id == widget.addressId) {
          existing = address;
          break;
        }
      }
    }
    _prefill(existing);

    return Scaffold(
      appBar: WHAppBar(title: widget.addressId == null ? 'Novo endereço' : 'Editar endereço'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                CountryField(
                  value: _country,
                  hint: 'O país define o preço e a moeda da lavagem.',
                  padding: const EdgeInsets.only(bottom: 16),
                  onChanged: _changeCountry,
                ),
                WHTextField(
                  label: 'Apelido',
                  hint: 'Casa, Trabalho...',
                  controller: _label,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => Validators.required(value, 'apelido'),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<AddressKind>(
                  initialValue: _kind,
                  decoration: const InputDecoration(labelText: 'Tipo de endereço'),
                  items: [
                    for (final kind in AddressKind.values)
                      DropdownMenuItem(value: kind, child: Text(kind.label)),
                  ],
                  onChanged: (value) => setState(() => _kind = value ?? AddressKind.home),
                ),
                const SizedBox(height: 16),
                WHTextField(
                  label: _brazil ? 'CEP' : 'Código postal',
                  hint: _brazil ? '00000-000' : null,
                  controller: _zip,
                  keyboardType: _brazil ? TextInputType.number : TextInputType.text,
                  inputFormatters: [_brazil ? Masks.cep : LengthLimitingTextInputFormatter(12)],
                  validator: (value) => Validators.required(value, _brazil ? 'CEP' : 'código postal'),
                  suffixIcon: _brazil
                      ? IconButton(
                          icon: Icon(PhosphorIcons.magnifyingGlass, size: 20),
                          tooltip: 'Buscar CEP',
                          onPressed: _lookingUpCep ? null : _lookupCep,
                        )
                      : null,
                  onChanged: _brazil ? null : (text) => setState(() => _typedZip = text),
                ),
                if (!_brazil)
                  PlaceSuggestions(
                    kind: 'postal_code',
                    country: _country,
                    typed: _typedZip,
                    onPlace: _fillPlace,
                  ),
                if (_lookingUpCep) ...[
                  const SizedBox(height: 8),
                  const LinearProgressIndicator(minHeight: 2),
                ],
                const SizedBox(height: 16),
                WHTextField(
                  label: 'Rua / Avenida',
                  hint: _brazil ? null : 'Digite o número e a rua',
                  controller: _street,
                  textCapitalization: TextCapitalization.words,
                  validator: (value) => Validators.required(value, 'rua'),
                  onChanged: _brazil ? null : (text) => setState(() => _typedStreet = text),
                ),
                if (!_brazil)
                  PlaceSuggestions(
                    kind: 'address',
                    country: _country,
                    typed: _typedStreet,
                    near: _city.text.trim(),
                    onPlace: _fillPlace,
                  ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 1,
                      child: WHTextField(
                        label: 'Número',
                        controller: _number,
                        keyboardType: _brazil ? TextInputType.number : TextInputType.text,
                        validator: (value) => Validators.required(value, 'número'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: WHTextField(
                        label: 'Complemento',
                        controller: _complement,
                        hint: 'Apto, bloco...',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                WHTextField(
                  label: _brazil ? 'Bairro' : 'Bairro (opcional)',
                  controller: _district,
                  textCapitalization: TextCapitalization.words,
                  validator: _brazil ? (value) => Validators.required(value, 'bairro') : null,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: WHTextField(
                        label: 'Cidade',
                        controller: _city,
                        textCapitalization: TextCapitalization.words,
                        validator: (value) => Validators.required(value, 'cidade'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 1,
                      child: WHTextField(
                        label: _brazil ? 'UF' : 'Estado',
                        controller: _state,
                        textCapitalization: _brazil ? TextCapitalization.characters : TextCapitalization.words,
                        validator: (value) => Validators.required(value, 'estado'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                WHTextField(
                  label: 'Observações',
                  hint: 'Ex.: Portão azul, ligar ao chegar',
                  controller: _notes,
                  maxLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  title: const Text('Há água e energia no local?'),
                  subtitle: const Text('Importante para o lavador'),
                  value: _hasWaterAndPower,
                  onChanged: (value) => setState(() => _hasWaterAndPower = value),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: WHButton(
                        label: 'Localização atual',
                        style: WHButtonStyle.secondary,
                        height: 48,
                        icon: Icon(PhosphorIcons.crosshair, size: 18),
                        onPressed: _useCurrentLocation,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: WHButton(
                        label: 'Escolher no mapa',
                        style: WHButtonStyle.secondary,
                        height: 48,
                        icon: Icon(PhosphorIcons.mapPin, size: 18),
                        onPressed: _openMap,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                WHButton(label: 'Salvar endereço', onPressed: _save, loading: _saving),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
