import 'package:image_picker/image_picker.dart';
import '../../../../core/domain/entities/order.dart';

abstract interface class OrderRepository {
  Future<List<Order>> getOrders();
  Future<Order?> getOrder(String id);
  Future<Order> createOrder(Order order);
  Future<Order> updateOrder(Order order);
  Future<void> addReview(String orderId, Review review);
  Future<Review?> getReview(String orderId);
  Stream<List<Order>> watchOrders();
  Future<void> advanceStatuses();

  /// Before (customer) or after (Washer) photos of one car; returns the order.
  Future<Order> addPhotos(String orderId, String itemId, List<XFile> photos);
}
