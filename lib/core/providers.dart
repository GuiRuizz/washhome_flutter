import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'storage/app_storage.dart';
import '../features/auth/data/mock_auth_repository.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/vehicles/data/mock_vehicle_repository.dart';
import '../features/vehicles/domain/repositories/vehicle_repository.dart';
import '../features/addresses/data/mock_address_repository.dart';
import '../features/addresses/domain/repositories/address_repository.dart';
import '../features/services/data/mock_service_repository.dart';
import '../features/services/domain/repositories/service_repository.dart';
import '../features/services/domain/usecases/calculate_price.dart';
import '../features/payments/data/mock_payment_repository.dart';
import '../features/payments/domain/repositories/payment_repository.dart';
import '../features/orders/data/mock_order_repository.dart';
import '../features/booking/data/mock_booking_repository.dart';
import '../features/booking/domain/repositories/booking_repository.dart';
import '../features/tracking/data/mock_tracking_repository.dart';
import '../features/tracking/domain/repositories/tracking_repository.dart';

/// Repository providers. Today they point to mock implementations; swapping
/// them for Firebase/Supabase implementations does not change any widget.
final appStorageProvider = Provider<AppStorage>((ref) => AppStorage());

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => MockAuthRepository(ref.read(appStorageProvider)),
);

final vehicleRepositoryProvider = Provider<VehicleRepository>(
  (ref) => MockVehicleRepository(),
);

final addressRepositoryProvider = Provider<AddressRepository>(
  (ref) => MockAddressRepository(),
);

final serviceRepositoryProvider = Provider<ServiceRepository>(
  (ref) => MockServiceRepository(),
);

final paymentRepositoryProvider = Provider<PaymentRepository>(
  (ref) => MockPaymentRepository(),
);

final orderRepositoryProvider = Provider<MockOrderRepository>(
  (ref) => MockOrderRepository(),
);

final bookingRepositoryProvider = Provider<BookingRepository>(
  (ref) => MockBookingRepository(ref.read(orderRepositoryProvider)),
);

final trackingRepositoryProvider = Provider<TrackingRepository>(
  (ref) => MockTrackingRepository(ref.read(orderRepositoryProvider)),
);

final calculatePriceProvider = Provider<CalculatePrice>((ref) => const CalculatePrice());
