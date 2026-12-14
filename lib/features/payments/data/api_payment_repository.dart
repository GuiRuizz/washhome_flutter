import '../../../core/domain/entities/enums.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/payment_repository.dart';

class ApiPaymentRepository implements PaymentRepository {
  ApiPaymentRepository(this._api);

  final ApiClient _api;

  @override
  List<PaymentMethod> getMethods() => const [PaymentMethod.pix, PaymentMethod.creditCard];

  @override
  Future<CouponResult> validateCoupon(String code) async {
    final data = await _api.post(
      '/catalog/coupons/validate',
      body: {'code': code.trim()},
      auth: false,
    );
    final map = (data as Map).cast<String, dynamic>();
    return CouponResult(
      valid: map['valid'] == true,
      rate: (map['rate'] as num?)?.toDouble() ?? 0,
      message: map['message'] as String?,
    );
  }
}
