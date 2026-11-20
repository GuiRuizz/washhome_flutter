import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/errors/app_exception.dart';
import '../domain/repositories/vehicle_repository.dart';

class MockVehicleRepository implements VehicleRepository {
  List<Vehicle> _vehicles = [
    const Vehicle(
      id: 'v1',
      brand: 'Honda',
      model: 'Civic',
      color: 'Prata',
      plate: 'ABC-1234',
      type: VehicleType.sedan,
      isPrimary: true,
    ),
    const Vehicle(
      id: 'v2',
      brand: 'Jeep',
      model: 'Renegade',
      color: 'Branco',
      plate: 'XYZ9A88',
      type: VehicleType.suv,
    ),
  ];

  @override
  Future<List<Vehicle>> getVehicles() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_vehicles);
  }

  @override
  Future<Vehicle> addVehicle(Vehicle vehicle) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final toAdd = vehicle.isPrimary
        ? _vehicles.map((v) => v.copyWith(isPrimary: false)).toList()
        : _vehicles;
    final created = vehicle.copyWith(
      id: vehicle.id.isEmpty ? 'v-${DateTime.now().microsecondsSinceEpoch}' : vehicle.id,
    );
    _vehicles = [created, ...toAdd];
    return created;
  }

  @override
  Future<Vehicle> updateVehicle(Vehicle vehicle) async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final index = _vehicles.indexWhere((v) => v.id == vehicle.id);
    if (index < 0) throw const AppException('Veículo não encontrado');
    var list = _vehicles;
    if (vehicle.isPrimary) {
      list = list.map((v) => v.copyWith(isPrimary: false)).toList();
    }
    final updated = List<Vehicle>.from(list);
    updated[index] = vehicle;
    _vehicles = updated;
    return vehicle;
  }

  @override
  Future<void> deleteVehicle(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    _vehicles = _vehicles.where((v) => v.id != id).toList();
    if (_vehicles.isNotEmpty && !_vehicles.any((v) => v.isPrimary)) {
      _vehicles[0] = _vehicles[0].copyWith(isPrimary: true);
    }
  }

  @override
  Future<void> setPrimary(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _vehicles = [
      for (final v in _vehicles) v.copyWith(isPrimary: v.id == id),
    ];
  }
}
