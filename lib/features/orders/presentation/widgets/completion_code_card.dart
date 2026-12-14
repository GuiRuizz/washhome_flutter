import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/domain/entities/enums.dart';
import '../../../../core/domain/entities/order.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/wh_card.dart';

/// Shown to the customer while the car is being washed: the Washer needs this
/// code to finish the order and get paid.
class CompletionCodeCard extends StatelessWidget {
  const CompletionCodeCard({super.key, required this.order});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final code = order.completionCode;
    if (order.status != OrderStatus.washing || code == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return WHCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.key, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text('Código de conclusão', style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  code,
                  semanticsLabel: 'Código ${code.split('').join(' ')}',
                  style: theme.textTheme.displayLarge?.copyWith(letterSpacing: 8),
                ),
              ),
              IconButton(
                tooltip: 'Copiar código',
                icon: const Icon(Icons.copy),
                onPressed: () async {
                  await Clipboard.setData(ClipboardData(text: code));
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Código copiado')));
                  }
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Quando o Washer terminar, confira o carro e passe este código para ele. '
            'É com ele que o serviço é finalizado e o Washer recebe pelo trabalho.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
