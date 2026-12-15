// Read-only views of the Washer endpoints (/provider/*). Money in the wallet
// comes in cents, as the API keeps it.

typedef Json = Map<String, dynamic>;

DateTime _date(Object? v) => DateTime.parse(v as String);
int _int(Object? v) => (v as num?)?.toInt() ?? 0;

class WasherProfile {
  WasherProfile.fromJson(Json j)
      : isAvailable = j['isAvailable'] == true,
        hasPixKey = j['hasPixKey'] == true,
        rating = (j['rating'] as num?)?.toDouble() ?? 0,
        ratingCount = _int(j['ratingCount']);

  final bool isAvailable;
  final bool hasPixKey;
  final double rating;
  final int ratingCount;
}

class Earnings {
  Earnings.fromJson(Json j)
      : totalEarned = (j['totalEarned'] as num?)?.toDouble() ?? 0,
        totalPlatformFee = (j['totalPlatformFee'] as num?)?.toDouble() ?? 0,
        completedOrders = _int(j['completedOrders']);

  final double totalEarned;
  final double totalPlatformFee;
  final int completedOrders;
}

const pixKeyTypeLabel = {
  'cpf': 'CPF',
  'cnpj': 'CNPJ',
  'email': 'E-mail',
  'phone': 'Celular',
  'random': 'Chave aleatória',
};

const walletEntryLabel = {
  'service_credit': 'Serviço concluído',
  'payout': 'Saque Pix',
  'payout_fee': 'Taxa de saque',
  'payout_reversal': 'Saque devolvido',
  'adjustment': 'Ajuste',
};

class WalletEntry {
  WalletEntry.fromJson(Json j)
      : id = j['id'] as String,
        kind = j['kind'] as String,
        amountCents = _int(j['amountCents']),
        availableAt = _date(j['availableAt']),
        note = j['note'] as String? ?? '',
        createdAt = _date(j['createdAt']);

  final String id;
  final String kind;
  final int amountCents;
  final DateTime availableAt;
  final String note;
  final DateTime createdAt;
}

class WalletPayout {
  WalletPayout.fromJson(Json j)
      : id = j['id'] as String,
        kind = j['kind'] as String,
        status = j['status'] as String,
        feeCents = _int(j['feeCents']),
        netCents = _int(j['netCents']),
        failureReason = j['failureReason'] as String? ?? '',
        createdAt = _date(j['createdAt']);

  final String id;
  /// auto (Wednesday sweep) or manual.
  final String kind;
  /// pending, sent or failed.
  final String status;
  final int feeCents;
  final int netCents;
  final String failureReason;
  final DateTime createdAt;
}

class WalletSummary {
  WalletSummary.fromJson(Json j)
      : balanceCents = _int(j['balanceCents']),
        availableCents = _int(j['availableCents']),
        pendingCents = _int(j['pendingCents']),
        hasPixKey = j['hasPixKey'] == true,
        pixKeyType = j['pixKeyType'] as String? ?? '',
        pixKey = j['pixKey'] as String? ?? '',
        freeWithdrawalsLeft = _int(j['freeWithdrawalsLeft']),
        freeWithdrawalsPerWeek = _int(j['freeWithdrawalsPerWeek']),
        withdrawalFeePercent = _int(j['withdrawalFeePercent']),
        minWithdrawalCents = _int(j['minWithdrawalCents']),
        nextAutoPayoutAt = _date(j['nextAutoPayoutAt']),
        entries = [for (final e in j['entries'] as List? ?? const []) WalletEntry.fromJson((e as Map).cast())],
        payouts = [for (final p in j['payouts'] as List? ?? const []) WalletPayout.fromJson((p as Map).cast())];

  final int balanceCents;
  final int availableCents;
  final int pendingCents;
  final bool hasPixKey;
  final String pixKeyType;
  /// Masked by the API.
  final String pixKey;
  final int freeWithdrawalsLeft;
  final int freeWithdrawalsPerWeek;
  final int withdrawalFeePercent;
  final int minWithdrawalCents;
  final DateTime nextAutoPayoutAt;
  final List<WalletEntry> entries;
  final List<WalletPayout> payouts;
}

class PayoutPreview {
  PayoutPreview.fromJson(Json j)
      : amountCents = _int(j['amountCents']),
        feeCents = _int(j['feeCents']),
        netCents = _int(j['netCents']);

  final int amountCents;
  final int feeCents;
  final int netCents;
}
