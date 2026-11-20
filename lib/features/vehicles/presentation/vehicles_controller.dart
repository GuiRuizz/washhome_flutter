import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/vehicle.dart';
import '../../../core/providers.dart';

final vehiclesControllerProvider =
    AsyncNotifierProvider<VehiclesController, List<Vehicle>>(VehiclesController.new);

class VehiclesController extends AsyncNotifier<List<Vehicle>> {
  @override
  Future<List<Vehicle>> build() => ref.read(vehicleRepositoryProvider).getVehicles();

  Future<void> add(Vehicle vehicle) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleRepositoryProvider).addVehicle(vehicle);
      return ref.read(vehicleRepositoryProvider).getVehicles();
    });
  }

  Future<void> updateVehicle(Vehicle vehicle) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleRepositoryProvider).updateVehicle(vehicle);
      return ref.read(vehicleRepositoryProvider).getVehicles();
    });
  }

  Future<void> remove(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleRepositoryProvider).deleteVehicle(id);
      return ref.read(vehicleRepositoryProvider).getVehicles();
    });
  }

  Future<void> setPrimary(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(vehicleRepositoryProvider).setPrimary(id);
      return ref.read(vehicleRepositoryProvider).getVehicles();
    });
  }
}
