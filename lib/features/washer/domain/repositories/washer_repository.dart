import 'package:image_picker/image_picker.dart';

import '../../../../core/domain/entities/order.dart';
import '../washer_models.dart';

abstract interface class WasherRepository {
  Future<WasherProfile> profile();
  Future<void> setAvailability(bool available);
  Future<void> setCountry(String country);
  Future<Earnings> earnings();
  Future<List<Order>> jobs();
  Future<List<Order>> availableJobs();
  Future<Order> accept(String orderId);
  /// accepted → onTheWay → arrived → washing.
  Future<Order> advance(String orderId);
  /// Finishes the order with the customer's code.
  Future<Order> complete(String orderId, String code);
  Future<void> sendLocation(String orderId, double lat, double lng);
  Future<void> openDispute(String orderId, String reason, List<XFile> photos);

  Future<WalletSummary> wallet();
  Future<ProviderGoals> goals();
  Future<PayoutPreview> payoutPreview(int amountCents);
  /// [idempotencyKey]: same key for retries of one withdrawal.
  Future<WalletPayout> requestPayout(int amountCents, String idempotencyKey);
  Future<void> setPixKey({required String keyType, required String key, required String password});
}
