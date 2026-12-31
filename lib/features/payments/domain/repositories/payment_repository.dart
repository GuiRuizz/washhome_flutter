import '../../../../core/domain/entities/enums.dart';

class CouponResult {
  const CouponResult({required this.valid, required this.rate, this.message});

  final bool valid;
  final double rate;
  final String? message;
}

abstract interface class PaymentRepository {
  /// What can pay in [currency]: Pix only exists in reais.
  List<PaymentMethod> getMethods([String currency = 'BRL']);
  Future<CouponResult> validateCoupon(String code);

  /// Creates (or reuses) the order's Stripe PaymentIntent.
  Future<({String clientSecret, String publishableKey})> createIntent(
    String orderId,
    PaymentMethod method,
  );

  /// Payment state after the API syncs it with Stripe (`paid`, `processing`...).
  Future<String> paymentStatus(String orderId);
}
