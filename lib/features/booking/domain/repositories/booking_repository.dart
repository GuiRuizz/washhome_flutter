import '../../../../core/domain/entities/order.dart';

abstract interface class BookingRepository {
  Future<Order> confirmOrder(Order order);
}
