import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../domain/repositories/address_repository.dart';

class MockAddressRepository implements AddressRepository {
  List<Address> _addresses = [
    const Address(
      id: 'a1',
      label: 'Casa',
      kind: AddressKind.home,
      street: 'Rua das Acácias',
      number: '142',
      complement: 'Apto 32',
      district: 'Vila Mariana',
      city: 'São Paulo',
      state: 'SP',
      zip: '04020-000',
      lat: -23.5896,
      lng: -46.6357,
      notes: 'Portão azul, ligar ao chegar',
      hasWaterAndPower: true,
    ),
    const Address(
      id: 'a2',
      label: 'Trabalho',
      kind: AddressKind.work,
      street: 'Av. Paulista',
      number: '1106',
      district: 'Bela Vista',
      city: 'São Paulo',
      state: 'SP',
      zip: '01310-915',
      lat: -23.5610,
      lng: -46.6560,
      hasWaterAndPower: false,
    ),
  ];

  @override
  Future<List<Address>> getAddresses() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_addresses);
  }

  @override
  Future<Address> addAddress(Address address) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final created = address.copyWith(
      id: address.id.isEmpty ? 'a-${DateTime.now().microsecondsSinceEpoch}' : address.id,
    );
    _addresses = [created, ..._addresses];
    return created;
  }

  @override
  Future<Address> updateAddress(Address address) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final index = _addresses.indexWhere((a) => a.id == address.id);
    if (index < 0) throw const AppException('Endereço não encontrado');
    final updated = List<Address>.from(_addresses);
    updated[index] = address;
    _addresses = updated;
    return address;
  }

  @override
  Future<void> deleteAddress(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _addresses = _addresses.where((a) => a.id != id).toList();
  }

  @override
  Future<CepInfo> lookupCep(String cep) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final digits = cep.replaceAll(RegExp(r'\D'), '');
    if (digits.length != 8) throw const AppException('CEP inválido');
    // Mock lookup: a few known prefixes plus a generic fallback.
    return switch (digits.substring(0, 2)) {
      '01' => const CepInfo(
          street: 'Av. Paulista', district: 'Bela Vista', city: 'São Paulo', state: 'SP'),
      '04' => const CepInfo(
          street: 'Rua das Acácias', district: 'Vila Mariana', city: 'São Paulo', state: 'SP'),
      '20' => const CepInfo(
          street: 'Rua da Quitanda', district: 'Centro', city: 'Rio de Janeiro', state: 'RJ'),
      '30' => const CepInfo(
          street: 'Rua dos Timbiras', district: 'Lourdes', city: 'Belo Horizonte', state: 'MG'),
      _ => const CepInfo(
          street: 'Rua Exemplo', district: 'Centro', city: 'São Paulo', state: 'SP'),
    };
  }
}
