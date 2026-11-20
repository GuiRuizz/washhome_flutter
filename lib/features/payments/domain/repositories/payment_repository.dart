import '../../../../core/domain/entities/enums.dart';

class CouponResult {
  const CouponResult({required this.valid, required this.rate, this.message});

  final bool valid;
  final double rate;
  final String? message;
}

abstract interface class PaymentRepository {
  List<PaymentMethod> getMethods();
  Future<CouponResult> validateCoupon(String code);
}
