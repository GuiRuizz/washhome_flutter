import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/domain/entities/order.dart';
import '../../../core/network/api_client.dart';
import '../domain/repositories/washer_repository.dart';
import '../domain/washer_models.dart';

class ApiWasherRepository implements WasherRepository {
  ApiWasherRepository(this._api);

  final ApiClient _api;

  Json _map(dynamic data) => (data as Map).cast<String, dynamic>();
  Order _order(dynamic data) => Order.fromJson(_map(data));
  List<Order> _orders(dynamic data) => [for (final o in data as List) _order(o)];

  @override
  Future<WasherProfile> profile() async => WasherProfile.fromJson(_map(await _api.get('/provider/me')));

  @override
  Future<void> setAvailability(bool available) =>
      _api.post('/provider/me/availability', body: {'isAvailable': available}, auth: true);

  @override
  Future<void> setCountry(String country) => _api.patch('/provider/me', body: {'country': country});

  @override
  Future<Earnings> earnings() async => Earnings.fromJson(_map(await _api.get('/provider/earnings')));

  @override
  Future<List<Order>> jobs() async => _orders(await _api.get('/provider/orders', query: {'pageSize': 100}));

  @override
  Future<List<Order>> availableJobs() async =>
      _orders(await _api.get('/provider/orders/available', query: {'pageSize': 50}));

  @override
  Future<Order> accept(String orderId) async => _order(await _api.post('/orders/$orderId/accept', auth: true));

  @override
  Future<Order> advance(String orderId) async => _order(await _api.post('/orders/$orderId/advance', auth: true));

  @override
  Future<Order> complete(String orderId, String code) async =>
      _order(await _api.post('/orders/$orderId/complete', body: {'code': code}, auth: true));

  @override
  Future<void> sendLocation(String orderId, double lat, double lng) =>
      _api.post('/orders/$orderId/location', body: {'lat': lat, 'lng': lng}, auth: true);

  @override
  Future<void> openDispute(String orderId, String reason, List<XFile> photos) async {
    final form = FormData.fromMap({
      'reason': reason,
      'photos': [
        for (final photo in photos) MultipartFile.fromBytes(await photo.readAsBytes(), filename: photo.name),
      ],
    });
    await _api.upload('/orders/$orderId/completion-dispute', form);
  }

  @override
  Future<WalletSummary> wallet() async => WalletSummary.fromJson(_map(await _api.get('/provider/wallet')));

  @override
  Future<ProviderGoals> goals() async => ProviderGoals.fromJson(_map(await _api.get('/provider/goals')));

  @override
  Future<PayoutPreview> payoutPreview(int amountCents) async => PayoutPreview.fromJson(
        _map(await _api.get('/provider/wallet/preview', query: {'amountCents': amountCents})),
      );

  @override
  Future<WalletPayout> requestPayout(int amountCents, String idempotencyKey) async => WalletPayout.fromJson(
        _map(await _api.post(
          '/provider/wallet/payouts',
          body: {'amountCents': amountCents},
          auth: true,
          headers: {'Idempotency-Key': idempotencyKey},
        )),
      );

  @override
  Future<void> setPixKey({required String keyType, required String key, required String password}) =>
      _api.put('/provider/pix-key', body: {'keyType': keyType, 'key': key, 'password': password});
}
