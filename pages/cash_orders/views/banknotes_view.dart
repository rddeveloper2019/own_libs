import 'package:altay/models/banknote.dart';
import 'package:flutter/material.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';

import 'package:altay/generated/l10n.dart';
import 'banknote_view_card.dart';

class BanknotesView extends StatelessWidget {
  final List<Banknote> banknotes;
  final List<Banknote> coins;

  const BanknotesView({super.key, required this.banknotes, required this.coins});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 8,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          width: double.infinity,
        ),
        if (banknotes.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              S.of(context).banknotes,
              style: context.h3,
              textAlign: TextAlign.left,
            ),
          ),
          ...banknotes.map(
            (banknote) => BanknoteViewCard(
              banknote: banknote,
              number: banknote.number,
            ),
          ),
        ],
        if (coins.isNotEmpty) ...[
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Text(
              S.of(context).coins,
              style: context.h3,
            ),
          ),
          ...coins.map(
            (coin) => BanknoteViewCard(
              banknote: coin,
              number: coin.number,
            ),
          ),
        ],
      ],
    );
  }
}
