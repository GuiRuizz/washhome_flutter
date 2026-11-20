import 'dart:async';
import '../../../../core/domain/entities/address.dart';
import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/domain/entities/vehicle.dart';
import '../../../../core/domain/entities/wash_service.dart';
import '../../../../core/errors/app_exception.dart';
import '../domain/repositories/order_repository.dart';

class MockOrderRepository implements OrderRepository {
  MockOrderRepository() {
    final now = DateTime.now();
    final address = const Address(
      id: 'a1',
      label: 'Casa',
      kind: AddressKind.home,
      street: 'Rua das Acácias',
      number: '142',
      district: 'Vila Mariana',
      city: 'São Paulo',
      state: 'SP',
      zip: '04020-000',
      lat: -23.5896,
      lng: -46.6357,
      hasWaterAndPower: true,
    );
    final vehicle = const Vehicle(
      id: 'v1',
      brand: 'Honda',
      model: 'Civic',
      color: 'Prata',
      plate: 'ABC-1234',
      type: VehicleType.sedan,
      isPrimary: true,
    );
    final service = const WashService(
      id: 'srv-completa',
      name: 'Lavagem Completa',
      description: 'Externa + aspiração e limpeza interna',
      durationMin: 70,
      basePrice: 70,
    );
    final washer = const Washer(
      id: 'w1',
      name: 'Rafael Costa',
      rating: 4.9,
      phone: '(11) 97777-6655',
      tools: 'Furgão equipado · produtos premium',
      lat: -23.5960,
      lng: -46.6410,
    );
    _orders = [
      Order(
        id: 'WH-2048',
        vehicle: vehicle,
        service: service,
        address: address,
        scheduledAt: now.add(const Duration(days: 1, hours: 4)),
        price: 80.5,
        total: 80.5,
        paymentMethod: PaymentMethod.pix,
        status: OrderStatus.accepted,
        washer: washer,
        createdAt: now.subtract(const Duration(hours: 2)),
      ),
      Order(
        id: 'WH-2010',
        vehicle: vehicle,
        service: const WashService(
          id: 'srv-premium',
          name: 'Lavagem Premium',
          description: 'Completa + cera líquida e hidratação de plásticos',
          durationMin: 100,
          basePrice: 110,
        ),
        address: address,
        scheduledAt: now.subtract(const Duration(days: 10)),
        price: 143,
        total: 143,
        paymentMethod: PaymentMethod.creditCard,
        status: OrderStatus.completed,
        washer: washer,
        createdAt: now.subtract(const Duration(days: 11)),
      ),
      Order(
        id: 'WH-1998',
        vehicle: vehicle,
        service: service,
        address: address,
        scheduledAt: now.subtract(const Duration(days: 20)),
        price: 80.5,
        total: 80.5,
        paymentMethod: PaymentMethod.cash,
        status: OrderStatus.cancelled,
        createdAt: now.subtract(const Duration(days: 21)),
      ),
    ];
    _timer = Timer.periodic(const Duration(seconds: 10), (_) {
      advanceStatuses();
    });
  }

  final StreamController<List<Order>> _controller =
      StreamController<List<Order>>.broadcast();
  final Map<String, Review> _reviews = {};
  Timer? _timer;
  List<Order> _orders = [];

  @override
  Stream<List<Order>> watchOrders() async* {
    // Entrega o estado atual antes de assinar as atualizações.
    yield List<Order>.unmodifiable(_orders);
    yield* _controller.stream;
  }

  List<Order> get snapshot => List.unmodifiable(_orders);

  void _emit() {
    if (!_controller.isClosed) _controller.add(List.unmodifiable(_orders));
  }

  @override
  Future<List<Order>> getOrders() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_orders);
  }

  @override
  Future<Order?> getOrder(String id) async {
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return _find(id);
  }

  Order? _find(String id) {
    try {
      return _orders.firstWhere((o) => o.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<Order> createOrder(Order order) async {
    await Future<void>.delayed(const Duration(milliseconds: 900));
    final created = order.copyWith(
      id: order.id.isEmpty ? 'WH-${DateTime.now().millisecondsSinceEpoch}' : order.id,
      washer: order.washer ??
          const Washer(
            id: 'w1',
            name: 'Rafael Costa',
            rating: 4.9,
            phone: '(11) 97777-6655',
            tools: 'Furgão equipado',
            lat: -23.5960,
            lng: -46.6410,
          ),
    );
    _orders = [created, ..._orders];
    _emit();
    return created;
  }

  @override
  Future<Order> updateOrder(Order order) async {
    final index = _orders.indexWhere((o) => o.id == order.id);
    if (index < 0) throw const AppException('Pedido não encontrado');
    final updated = List<Order>.from(_orders)..[index] = order;
    _orders = updated;
    _emit();
    return order;
  }

  @override
  Future<void> addReview(String orderId, Review review) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    _reviews[orderId] = review;
  }

  @override
  Future<Review?> getReview(String orderId) async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return _reviews[orderId];
  }

  Review? reviewFor(String orderId) => _reviews[orderId];

  @override
  Future<void> advanceStatuses() async {
    var changed = false;
    final updated = <Order>[];
    for (final order in _orders) {
      final next = order.status.next;
      if (order.status.isActive && next != null) {
        updated.add(order.copyWith(status: next));
        changed = true;
      } else {
        updated.add(order);
      }
    }
    if (changed) {
      _orders = updated;
      _emit();
    }
  }

  void dispose() {
    _timer?.cancel();
    _controller.close();
  }
}
