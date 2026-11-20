import '../../../../core/domain/entities/vehicle.dart';

abstract interface class VehicleRepository {
  Future<List<Vehicle>> getVehicles();
  Future<Vehicle> addVehicle(Vehicle vehicle);
  Future<Vehicle> updateVehicle(Vehicle vehicle);
  Future<void> deleteVehicle(String id);
  Future<void> setPrimary(String id);
}
