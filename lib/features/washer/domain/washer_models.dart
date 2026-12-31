import 'package:intl/intl.dart';

import '../../../core/utils/countries.dart';

// Read-only views of the Washer endpoints (/provider/*). Money in the wallet
// comes in cents, as the API keeps it.

typedef Json = Map<String, dynamic>;

DateTime _date(Object? v) => DateTime.parse(v as String);
int _int(Object? v) => (v as num?)?.toInt() ?? 0;

class WasherProfile {
  WasherProfile.fromJson(Json j)
      : isAvailable = j['isAvailable'] == true,
        hasPixKey = j['hasPixKey'] == true,
        country = j['country'] as String? ?? baseCountry,
        rating = (j['rating'] as num?)?.toDouble() ?? 0,
        ratingCount = _int(j['ratingCount']);

  final bool isAvailable;
  final bool hasPixKey;
  /// Where they work: they only get orders from it.
  final String country;
  final double rating;
  final int ratingCount;

  /// Pix pays Washers in Brazil; abroad the team sends the money.
  bool get canWork => hasPixKey || country != baseCountry;
}

class Earnings {
  Earnings.fromJson(Json j)
      : totalEarned = (j['totalEarned'] as num?)?.toDouble() ?? 0,
        completedOrders = _int(j['completedOrders']);

  final double totalEarned;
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
  'goal_bonus': 'Bônus de meta',
};

class WalletEntry {
  WalletEntry.fromJson(Json j)
      : id = j['id'] as String,
        kind = j['kind'] as String,
        amountCents = _int(j['amountCents']),
        availableAt = _date(j['availableAt']),
        currency = j['currency'] as String? ?? baseCurrency,
        note = j['note'] as String? ?? '',
        createdAt = _date(j['createdAt']);

  final String id;
  final String kind;
  final int amountCents;
  final String currency;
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
        currency = j['currency'] as String? ?? baseCurrency,
        failureReason = j['failureReason'] as String? ?? '',
        createdAt = _date(j['createdAt']);

  final String id;
  /// auto (Wednesday sweep) or manual.
  final String kind;
  /// pending, sent or failed.
  final String status;
  final int feeCents;
  final int netCents;
  final String currency;
  final String failureReason;
  final DateTime createdAt;
}

/// What a Washer earned in a currency other than reais; currencies are never added up.
class CurrencyBalance {
  CurrencyBalance.fromJson(Json j)
      : currency = j['currency'] as String,
        balanceCents = _int(j['balanceCents']),
        availableCents = _int(j['availableCents']),
        pendingCents = _int(j['pendingCents']);

  final String currency;
  final int balanceCents;
  final int availableCents;
  final int pendingCents;
}

class WalletSummary {
  WalletSummary.fromJson(Json j)
      : country = j['country'] as String? ?? baseCountry,
        otherBalances = [
          for (final b in j['otherBalances'] as List? ?? const []) CurrencyBalance.fromJson((b as Map).cast()),
        ],
        balanceCents = _int(j['balanceCents']),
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

  final String country;
  final List<CurrencyBalance> otherBalances;
  /// In reais, like the two below.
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

// ---- Goals: targets set by the admin; each level reached pays a bonus.

const goalPeriodLabel = {'weekly': 'Semanal', 'monthly': 'Mensal', 'lifetime': 'Única'};

/// A goal amount: washes, or cents when the metric is `earnings`.
String goalValue(String metric, int n, String Function(double) currency) =>
    metric == 'earnings' ? currency(n / 100) : '$n ${n == 1 ? 'lavagem' : 'lavagens'}';

class GoalLevel {
  GoalLevel.fromJson(Json j)
      : level = _int(j['level']),
        target = _int(j['target']),
        bonusCents = _int(j['bonusCents']),
        achieved = j['achieved'] == true;

  final int level;
  final int target;
  final int bonusCents;
  final bool achieved;
}

class ProviderGoal {
  ProviderGoal.fromJson(Json j)
      : id = j['id'] as String,
        title = j['title'] as String,
        metric = j['metric'] as String,
        period = j['period'] as String,
        progress = _int(j['progress']),
        periodEndsAt = j['periodEndsAt'] == null ? null : _date(j['periodEndsAt']),
        levels = [for (final l in j['levels'] as List) GoalLevel.fromJson((l as Map).cast())];

  final String id;
  final String title;
  final String metric;
  final String period;
  final int progress;
  final DateTime? periodEndsAt;
  final List<GoalLevel> levels;
}

class GoalAchievement {
  GoalAchievement.fromJson(Json j)
      : title = j['title'] as String,
        level = _int(j['level']),
        bonusCents = _int(j['bonusCents']),
        achievedAt = _date(j['achievedAt']);

  final String title;
  final int level;
  final int bonusCents;
  final DateTime achievedAt;
}

class ProviderGoals {
  ProviderGoals.fromJson(Json j)
      : lastAchievement = j['lastAchievement'] == null ? null : GoalAchievement.fromJson((j['lastAchievement'] as Map).cast()),
        goals = [for (final g in j['goals'] as List) ProviderGoal.fromJson((g as Map).cast())];

  final GoalAchievement? lastAchievement;
  final List<ProviderGoal> goals;
}

/// "23/50" for washes, "R\$ 1.200/2.000" (no cents, to fit a card) for earnings.
String goalFraction(String metric, int progress, int target) {
  String reais(int cents) => NumberFormat.decimalPattern('pt_BR').format(cents ~/ 100);
  return metric == 'earnings' ? 'R\$ ${reais(progress)}/${reais(target)}' : '$progress/$target';
}

/// The goal closest to its next level (progress / target); ties: any of them.
({ProviderGoal goal, GoalLevel next, double ratio})? closestGoal(List<ProviderGoal> goals) {
  ({ProviderGoal goal, GoalLevel next, double ratio})? best;
  for (final goal in goals) {
    final next = goal.levels.where((l) => !l.achieved).firstOrNull;
    if (next == null) continue;
    final ratio = goal.progress / next.target;
    if (best == null || ratio > best.ratio) best = (goal: goal, next: next, ratio: ratio);
  }
  return best;
}
