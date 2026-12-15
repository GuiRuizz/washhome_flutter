import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'storage/app_storage.dart';
import 'network/api_client.dart';
import '../features/auth/data/api_auth_repository.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/vehicles/data/api_vehicle_repository.dart';
import '../features/vehicles/domain/repositories/vehicle_repository.dart';
import '../features/addresses/data/api_address_repository.dart';
import '../features/addresses/domain/repositories/address_repository.dart';
import '../features/services/data/api_service_repository.dart';
import '../features/services/domain/repositories/service_repository.dart';
import '../features/services/domain/usecases/calculate_price.dart';
import '../features/payments/data/api_payment_repository.dart';
import '../features/payments/domain/repositories/payment_repository.dart';
import '../features/orders/data/api_order_repository.dart';
import '../features/orders/domain/repositories/order_repository.dart';
import '../features/tracking/data/api_tracking_repository.dart';
import '../features/tracking/domain/repositories/tracking_repository.dart';
import '../features/store/data/api_store_repository.dart';
import '../features/store/domain/repositories/store_repository.dart';
import '../features/washer/data/api_washer_repository.dart';
import '../features/washer/domain/repositories/washer_repository.dart';

/// Repository providers, all backed by the Wash Home Go API.
final appStorageProvider = Provider<AppStorage>((ref) => AppStorage());

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient(ref.read(appStorageProvider)));

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => ApiAuthRepository(ref.read(apiClientProvider), ref.read(appStorageProvider)),
);

final vehicleRepositoryProvider = Provider<VehicleRepository>(
  (ref) => ApiVehicleRepository(ref.read(apiClientProvider)),
);

final addressRepositoryProvider = Provider<AddressRepository>(
  (ref) => ApiAddressRepository(ref.read(apiClientProvider)),
);

final serviceRepositoryProvider = Provider<ServiceRepository>(
  (ref) => ApiServiceRepository(ref.read(apiClientProvider)),
);

final paymentRepositoryProvider = Provider<PaymentRepository>(
  (ref) => ApiPaymentRepository(ref.read(apiClientProvider)),
);

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => ApiOrderRepository(ref.read(apiClientProvider)),
);

final trackingRepositoryProvider = Provider<TrackingRepository>(
  (ref) => ApiTrackingRepository(ref.read(apiClientProvider)),
);

final washerRepositoryProvider = Provider<WasherRepository>(
  (ref) => ApiWasherRepository(ref.read(apiClientProvider)),
);

final storeRepositoryProvider = Provider<StoreRepository>(
  (ref) => ApiStoreRepository(ref.read(apiClientProvider)),
);

final calculatePriceProvider = Provider<CalculatePrice>((ref) => const CalculatePrice());
