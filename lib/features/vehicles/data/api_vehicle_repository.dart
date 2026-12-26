import '../../../core/domain/entities/enums.dart';
import '../../../core/domain/entities/vehicle.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/vehicle_repository.dart';

class ApiVehicleRepository implements VehicleRepository {
  ApiVehicleRepository(this._api);

  final ApiClient _api;

  @override
  Future<List<Vehicle>> getVehicles() async {
    final data = await _api.get('/vehicles');
    return (data as List).map((e) => _fromJson((e as Map).cast<String, dynamic>())).toList();
  }

  @override
  Future<Vehicle> addVehicle(Vehicle vehicle) async {
    final data = await _api.post('/vehicles', body: _toJson(vehicle), auth: true);
    return _fromJson((data as Map).cast<String, dynamic>());
  }

  @override
  Future<Vehicle> updateVehicle(Vehicle vehicle) async {
    final data = await _api.put('/vehicles/${vehicle.id}', body: _toJson(vehicle));
    return _fromJson((data as Map).cast<String, dynamic>());
  }

  @override
  Future<void> deleteVehicle(String id) async {
    await _api.delete('/vehicles/$id');
  }

  @override
  Future<void> setPrimary(String id) async {
    await _api.post('/vehicles/$id/primary', auth: true);
  }

  Map<String, dynamic> _toJson(Vehicle vehicle) => {
        'brand': vehicle.brand,
        'model': vehicle.model,
        'color': vehicle.color,
        'colorHex': vehicle.colorHex,
        'plate': vehicle.plate,
        'type': vehicle.type.value,
        'isPrimary': vehicle.isPrimary,
      };

  Vehicle _fromJson(Map<String, dynamic> json) {
    return Vehicle(
      id: '${json['id']}',
      brand: '${json['brand'] ?? ''}',
      model: '${json['model'] ?? ''}',
      color: '${json['color'] ?? ''}',
      colorHex: '${json['colorHex'] ?? ''}',
      plate: '${json['plate'] ?? ''}',
      type: VehicleType.values.firstWhere(
        (e) => e.value == json['type'],
        orElse: () => VehicleType.hatch,
      ),
      isPrimary: json['isPrimary'] == true,
    );
  }
}
