import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'storage/app_storage.dart';
import 'network/api_client.dart';
import 'network/api_config.dart';
import '../features/auth/data/api_auth_repository.dart';
import '../features/auth/data/mock_auth_repository.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/vehicles/data/api_vehicle_repository.dart';
import '../features/vehicles/data/mock_vehicle_repository.dart';
import '../features/vehicles/domain/repositories/vehicle_repository.dart';
import '../features/addresses/data/api_address_repository.dart';
import '../features/addresses/data/mock_address_repository.dart';
import '../features/addresses/domain/repositories/address_repository.dart';
import '../features/services/data/api_service_repository.dart';
import '../features/services/data/mock_service_repository.dart';
import '../features/services/domain/repositories/service_repository.dart';
import '../features/services/domain/usecases/calculate_price.dart';
import '../features/payments/data/api_payment_repository.dart';
import '../features/payments/data/mock_payment_repository.dart';
import '../features/payments/domain/repositories/payment_repository.dart';
import '../features/orders/data/api_order_repository.dart';
import '../features/orders/data/mock_order_repository.dart';
import '../features/orders/domain/repositories/order_repository.dart';
import '../features/booking/data/mock_booking_repository.dart';
import '../features/booking/domain/repositories/booking_repository.dart';
import '../features/tracking/data/api_tracking_repository.dart';
import '../features/tracking/data/mock_tracking_repository.dart';
import '../features/tracking/domain/repositories/tracking_repository.dart';

/// Repository providers. Today they point to mock implementations; swapping
/// them for Firebase/Supabase implementations does not change any widget.
final appStorageProvider = Provider<AppStorage>((ref) => AppStorage());

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient(ref.read(appStorageProvider)));

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  if (ApiConfig.enabled) {
    return ApiAuthRepository(ref.read(apiClientProvider), ref.read(appStorageProvider));
  }
  return MockAuthRepository(ref.read(appStorageProvider));
});

final vehicleRepositoryProvider = Provider<VehicleRepository>((ref) {
  if (ApiConfig.enabled) return ApiVehicleRepository(ref.read(apiClientProvider));
  return MockVehicleRepository();
});

final addressRepositoryProvider = Provider<AddressRepository>((ref) {
  if (ApiConfig.enabled) return ApiAddressRepository(ref.read(apiClientProvider));
  return MockAddressRepository();
});

final serviceRepositoryProvider = Provider<ServiceRepository>((ref) {
  if (ApiConfig.enabled) return ApiServiceRepository(ref.read(apiClientProvider));
  return MockServiceRepository();
});

final paymentRepositoryProvider = Provider<PaymentRepository>((ref) {
  if (ApiConfig.enabled) return ApiPaymentRepository(ref.read(apiClientProvider));
  return MockPaymentRepository();
});

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  if (ApiConfig.enabled) return ApiOrderRepository(ref.read(apiClientProvider));
  return MockOrderRepository();
});

final bookingRepositoryProvider = Provider<BookingRepository>((ref) {
  return MockBookingRepository(ref.read(orderRepositoryProvider));
});

final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  if (ApiConfig.enabled) return ApiTrackingRepository(ref.read(apiClientProvider));
  return MockTrackingRepository(ref.read(orderRepositoryProvider));
});

final calculatePriceProvider = Provider<CalculatePrice>((ref) => const CalculatePrice());
