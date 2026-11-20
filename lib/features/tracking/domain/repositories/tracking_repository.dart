import '../../../../core/domain/entities/order.dart';

abstract interface class TrackingRepository {
  Stream<Washer?> watchWasherPosition(String orderId);
  Future<void> cancelOrder(String orderId);
}
