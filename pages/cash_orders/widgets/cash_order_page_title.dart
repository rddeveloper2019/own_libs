import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rstyle_components/components/src/rs_tag.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';

import 'package:altay/generated/l10n.dart';

import 'package:altay/providers/cash_orders/cash_orders_provider.dart';

class CashOrderPageTile extends ConsumerWidget {
  const CashOrderPageTile({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderDetailsProvider = ref.watch(cashOrderDetailProvider);
    final viewState = orderDetailsProvider.value?.viewState;
    final orderState = orderDetailsProvider.value?.order.state;
    final statusName = orderState == null ? viewState?.name ?? 'NEW' : (orderState.toUpperCase());

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
      child: Column(
        spacing: 8,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RsTagStatus.primary(
            label: S.of(context).cashOrderStatusName(statusName),
            view: switch (statusName) {
              'REJECT' || 'NOT_ACCEPTED' => RsTagView.error,
              'EXECUTED' => RsTagView.success,
              _ => RsTagView.blank
            },
          ),
          Text(S.of(context).cashWithdrawalRequest, style: context.h2),
        ],
      ),
    );
  }
}
