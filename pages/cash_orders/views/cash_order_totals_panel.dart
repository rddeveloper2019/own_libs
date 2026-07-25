import 'package:flutter/material.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:intl/intl.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';
import 'package:altay/generated/l10n.dart';

class CashOrderTotalsPanel extends StatelessWidget {
  final CashOrder order;

  const CashOrderTotalsPanel({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("#,##0.00");
    final banknotesTotal = order.banknotesTotal;
    final rest = (order.cash?.amount ?? 0) - banknotesTotal;

    return RsPanel(
      gap: 6,
      children: [
        Row(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              S.of(context).coinsAndBanknotesAmount,
              style: context.textSR,
            ),
            Text(
              '${format.format(banknotesTotal)} ₽',
              style: context.textSM,
            ),
          ],
        ),
        Row(
          spacing: 12,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              S.of(context).remainderAtBankDiscretion,
              style: context.textSR,
            ),
            Text(
              '${format.format(rest)} ₽',
              style: context.textSM,
            ),
          ],
        ),
      ],
    );
  }
}
