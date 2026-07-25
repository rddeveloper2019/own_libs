import 'package:flutter/material.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/generated/l10n.dart';
import 'package:rstyle_components/components/src/rs_labeled_text.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';
import 'banknotes_view.dart';
import 'cash_order_amount_panel.dart';
import 'cash_order_branch_panel.dart';
import 'cash_order_totals_panel.dart';

class CashOrderView extends StatelessWidget {
  final CashOrder order;

  const CashOrderView({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 32,
      children: [
        CashOrderAmountPanel(
          order: order,
        ),
        Column(
          children: [
            BanknotesView(
              banknotes: order.cash?.banknotes ?? [],
              coins: order.cash?.coins ?? [],
            ),
            const SizedBox(
              height: 8,
            ),
            CashOrderTotalsPanel(
              order: order,
            ),
          ],
        ),
        if (order.cash?.direction != null)
          RsPanel(
            title: S.of(context).withdrawalDirections,
            children: [
              RsLabeledText(
                label: S.of(context).direction,
                text: order.cash?.direction ?? "",
              ),
            ],
          ),
        if (order.cash?.branch != null)
          CashOrderBranchPanel(
            branch: order.cash!.branch!,
            date: order.date,
          ),
        if (order.cash?.representativeName != null)
          RsPanel(
            title: S.of(context).recipient,
            children: [
              RsLabeledText(
                label: S.of(context).fio,
                text: order.cash!.representativeName!,
              ),
            ],
          ),
        if (order.cash?.identityDocument != null)
          RsPanel(
            title: S.of(context).passportRF,
            children: [
              RsLabeledText(
                label: S.of(context).passportInformation,
                text: order.cash!.identityDocument!,
              ),
            ],
          ),
        const Padding(padding: EdgeInsets.symmetric(vertical: 42)),
      ],
    );
  }
}
