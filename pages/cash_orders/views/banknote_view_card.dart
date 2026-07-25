import 'package:flutter/material.dart';
import 'package:altay/models/banknote.dart';
import 'package:intl/intl.dart';
import 'package:altay/generated/l10n.dart';
import 'package:rstyle_components/components/src/rs_labeled_text.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';

class BanknoteViewCard extends StatelessWidget {
  final Banknote banknote;
  final int? number;

  const BanknoteViewCard({
    super.key,
    required this.banknote,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("#,##0.00");

    if (banknote.nominal == null || number == null) {
      return const SizedBox.shrink();
    }
    return RsPanel(
      children: [
        RsLabeledText(
          label: S.of(context).denomination,
          text: '${banknote.nominal}',
        ),
        RsLabeledText(
          label: S.of(context).quantity,
          text: '$number',
        ),
        RsLabeledText(
          label: S.of(context).sum,
          text: '${format.format(banknote.nominal! * number!)} ₽',
        ),
      ],
    );
  }
}
