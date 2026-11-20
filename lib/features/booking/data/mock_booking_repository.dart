import '../../../../core/domain/entities/order.dart';
import '../../orders/domain/repositories/order_repository.dart';
import '../domain/repositories/booking_repository.dart';

class MockBookingRepository implements BookingRepository {
  const MockBookingRepository(this._orders);

  final OrderRepository _orders;

  @override
  Future<Order> confirmOrder(Order order) => _orders.createOrder(order);
}
