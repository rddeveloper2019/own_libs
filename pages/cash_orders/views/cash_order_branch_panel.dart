import 'package:altay/models/reference.dart';
import 'package:flutter/material.dart';
import 'package:rstyle_components/components/src/rs_labeled_text.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';
import 'package:rstyle_components/theme/color_scheme/rs_color_scheme.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';
import 'package:altay/utils/date_time_utils.dart';
import 'package:altay/generated/l10n.dart';

class CashOrderBranchPanel extends StatelessWidget {
  final BankBranch branch;
  final DateTime date;

  const CashOrderBranchPanel({super.key, required this.branch, required this.date});

  @override
  Widget build(BuildContext context) {
    return RsPanel(
      title: S.of(context).dateAndPlaceOfIssue,
      children: [
        RsLabeledText(
          label: S.of(context).receivingOffice,
          text: branch.name,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(
            branch.address,
            style: context.textSR.copyWith(color: context.contentPrimary),
          ),
        ),
        RsLabeledText(
          label: S.of(context).issueDate,
          text: formatShortDate(date),
        ),
      ],
    );
  }
}
