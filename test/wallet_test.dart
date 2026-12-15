import 'package:flutter_test/flutter_test.dart';
import 'package:washhome_flutter/features/washer/domain/washer_models.dart';
import 'package:washhome_flutter/features/washer/presentation/pages/wallet_page.dart';

void main() {
  test('withdrawal amount typed in reais becomes cents', () {
    expect(parseCents('20'), 2000);
    expect(parseCents('20,5'), 2050);
    expect(parseCents('1.234,56'), 123456);
    expect(parseCents('0,1'), 10);
    expect(parseCents(''), 0);
    expect(parseCents(',,'), 0);
  });

  test('reads the wallet as the API sends it', () {
    final wallet = WalletSummary.fromJson({
      'balanceCents': 10000,
      'availableCents': 6000,
      'pendingCents': 4000,
      'hasPixKey': true,
      'pixKeyType': 'email',
      'pixKey': '•••••.com',
      'freeWithdrawalsLeft': 4,
      'freeWithdrawalsPerWeek': 5,
      'withdrawalFeePercent': 3,
      'minWithdrawalCents': 2000,
      'nextAutoPayoutAt': '2026-12-16T00:00:00-03:00',
      'entries': [
        {
          'id': 'e1',
          'kind': 'service_credit',
          'amountCents': 4000,
          'availableAt': '2026-12-21T10:00:00-03:00',
          'note': 'WH-1',
          'createdAt': '2026-12-14T10:00:00-03:00',
        },
      ],
      'payouts': [
        {
          'id': 'p1',
          'kind': 'manual',
          'status': 'failed',
          'amountCents': 2000,
          'feeCents': 0,
          'netCents': 2000,
          'failureReason': 'Chave inválida',
          'createdAt': '2026-12-14T11:00:00-03:00',
        },
      ],
    });
    expect(wallet.availableCents, 6000);
    expect(wallet.entries.single.amountCents, 4000);
    expect(wallet.payouts.single.status, 'failed');
    expect(pixKeyTypeLabel[wallet.pixKeyType], 'E-mail');
  });
}
