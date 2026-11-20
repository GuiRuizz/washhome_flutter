import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/domain/entities/address.dart';
import '../../../core/providers.dart';

final addressesControllerProvider =
    AsyncNotifierProvider<AddressesController, List<Address>>(AddressesController.new);

class AddressesController extends AsyncNotifier<List<Address>> {
  @override
  Future<List<Address>> build() => ref.read(addressRepositoryProvider).getAddresses();

  Future<void> add(Address address) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(addressRepositoryProvider).addAddress(address);
      return ref.read(addressRepositoryProvider).getAddresses();
    });
  }

  Future<void> updateAddress(Address address) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(addressRepositoryProvider).updateAddress(address);
      return ref.read(addressRepositoryProvider).getAddresses();
    });
  }

  Future<void> remove(String id) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(addressRepositoryProvider).deleteAddress(id);
      return ref.read(addressRepositoryProvider).getAddresses();
    });
  }
}
