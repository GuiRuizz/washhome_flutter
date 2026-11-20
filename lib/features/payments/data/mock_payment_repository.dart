import '../../../../core/domain/entities/enums.dart';
import '../../../../core/errors/app_exception.dart';
import '../domain/repositories/payment_repository.dart';

class MockPaymentRepository implements PaymentRepository {
  static const _coupons = {'BEMVINDO10': 0.10};

  @override
  List<PaymentMethod> getMethods() => PaymentMethod.values;

  @override
  Future<CouponResult> validateCoupon(String code) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    final normalized = code.trim().toUpperCase();
    if (normalized.isEmpty) {
      throw const AppException('Informe o código do cupom');
    }
    final rate = _coupons[normalized];
    if (rate == null) {
      return const CouponResult(valid: false, rate: 0, message: 'Cupom inválido');
    }
    return CouponResult(valid: true, rate: rate, message: 'Cupom aplicado!');
  }
}
