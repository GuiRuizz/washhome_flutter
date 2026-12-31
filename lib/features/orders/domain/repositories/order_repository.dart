import 'package:image_picker/image_picker.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../services/domain/repositories/service_repository.dart' show OrderQuote;

abstract interface class OrderRepository {
  Future<List<Order>> getOrders();
  Future<Order?> getOrder(String id);
  /// [items]: each car as {vehicleId, serviceId, addOnIds}. [scheduledAt] null
  /// asks for a wash now. [seen] is the price on the screen: the API refuses the
  /// order (`price_changed`) when it is no longer the price.
  Future<Order> createOrder({
    required List<Map<String, Object?>> items,
    required String addressId,
    required DateTime? scheduledAt,
    required PaymentMethod paymentMethod,
    required OrderQuote seen,
    String? couponCode,
  });
  Future<Order> updateOrder(Order order);
  Future<void> addReview(String orderId, Review review);
  Future<Review?> getReview(String orderId);
  Stream<List<Order>> watchOrders();
  Future<void> advanceStatuses();

  /// Before (customer) or after (Washer) photos of one car; returns the order.
  Future<Order> addPhotos(String orderId, String itemId, List<XFile> photos);
}
