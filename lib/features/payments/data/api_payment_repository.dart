import '../../../core/domain/entities/enums.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/payment_repository.dart';

class ApiPaymentRepository implements PaymentRepository {
  ApiPaymentRepository(this._api);

  final ApiClient _api;

  @override
  List<PaymentMethod> getMethods([String currency = 'BRL']) =>
      [if (currency == 'BRL') PaymentMethod.pix, PaymentMethod.creditCard];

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

  @override
  Future<({String clientSecret, String publishableKey})> createIntent(
    String orderId,
    PaymentMethod method,
  ) async {
    final data = (await _api.post(
      '/orders/$orderId/payment-intent',
      body: {'method': method.value},
      auth: true,
    ) as Map)
        .cast<String, dynamic>();
    var key = data['publishableKey'] as String? ?? '';
    if (key.isEmpty) {
      final config = (await _api.get('/config', auth: false) as Map).cast<String, dynamic>();
      key = config['stripePublishableKey'] as String? ?? '';
    }
    final secret = data['clientSecret'] as String? ?? '';
    if (secret.isEmpty || key.isEmpty) {
      throw const AppException('O pagamento online não está disponível no momento.');
    }
    return (clientSecret: secret, publishableKey: key);
  }

  @override
  Future<String> paymentStatus(String orderId) async {
    final data = (await _api.get('/orders/$orderId/payment') as Map).cast<String, dynamic>();
    return data['status'] as String? ?? 'pending';
  }
}
