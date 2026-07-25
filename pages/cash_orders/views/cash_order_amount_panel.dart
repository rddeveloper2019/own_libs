import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rstyle_components/components/src/rs_checkbox.dart';
import 'package:rstyle_components/components/src/rs_labeled_text.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';
import 'package:rstyle_components/theme/color_scheme/rs_color_scheme.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/utils/text_editing_utils.dart';
import 'package:altay/generated/l10n.dart';

class CashOrderAmountPanel extends StatelessWidget {
  final CashOrder order;

  const CashOrderAmountPanel({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("#,##0.00");

    return RsPanel(
      title: S.of(context).withdrawalAmount,
      children: [
        RsLabeledText(
            label: S.of(context).account,
            text: formatRawAccountNumber(
              order.cash?.accountNumber ?? '',
            )),
        if (order.cash?.amount != null)
          RsLabeledText(
            label: S.of(context).sum,
            text: '${format.format(order.cash!.amount)} ₽',
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: RsCheckbox(
            name: 'cash-order-affirm',
            enabled: false,
            title: Text(S.of(context).cashWithdrawalAgreementText,
                style: context.textSR.copyWith(
                  color: context.contentDisabled,
                )),
            initialValue: true,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: RsCheckbox(
            name: 'bank-tariffs-affirm',
            enabled: false,
            title: Text(S.of(context).agreedWithBankTariffs,
                style: context.textSR.copyWith(
                  color: context.contentDisabled,
                )),
            initialValue: true,
          ),
        ),
      ],
    );
  }
}
