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
}
