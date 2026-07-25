import 'package:flutter/material.dart';
import 'package:altay/generated/l10n.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rstyle_components/components/src/rs_checkbox.dart';
import 'package:rstyle_components/components/src/rs_panel.dart';
import 'package:rstyle_components/components/src/rs_text_field.dart';
import 'package:rstyle_components/dialogs/rs_date_picker.dart';
import 'package:rstyle_components/theme/color_scheme/rs_color_scheme.dart';
import 'package:rstyle_components/theme/typography/rs_typography.dart';
import 'package:altay/components/dialogs/branch_selection_dialog.dart';
import 'package:altay/components/dialogs/date_picker.dart';
import 'package:altay/generated/assets.gen.dart';
import 'package:altay/models/banknote.dart';
import 'package:altay/providers/cash_orders/cash_order_form_provider.dart';
import 'package:altay/utils/date_time_utils.dart';
import 'package:altay/components/banknotes_selector.dart';
import 'package:altay/components/dialogs/account_selection_dialog.dart';
import 'package:altay/utils/text_editing_utils.dart';
import '../views/cash_order_totals_panel.dart';

class CashOrderForm extends ConsumerStatefulWidget {
  final GlobalKey<FormBuilderState> formKey;
  const CashOrderForm({
    super.key,
    required this.formKey,
  });

  @override
  ConsumerState createState() => _CashOrderFormState();
}

class _CashOrderFormState extends ConsumerState<CashOrderForm> {
  @override
  Widget build(BuildContext context) {
    final formProvider = ref.watch(cashOrderFormProvider);

    return formProvider.when(
      data: (formState) {
        final order = formState.order;

        return FormBuilder(
          key: widget.formKey,
          child: Column(
            spacing: 32,
            children: [
              RsPanel(
                children: [
                  RsTextField(
                    name: 'order_account',
                    label: S.of(context).account,
                    editing: true,
                    readOnly: true,
                    required: true,
                    isSearchField: true,
                    suffixIcon: Assets.icons.chevronDown.svg(),
                    initialValue: formatRawAccountNumber(formState.account?.number.toString() ?? ''),
                    openSearch: () {
                      showAccountSelector(
                        context,
                        singleSelect: true,
                        activeCurrency: "RUB",
                        initialSelection:
                            formState.account?.number != null ? [formState.account!.number.toString()] : null,
                        onAccountSelected: (accounts) {
                          ref.read(cashOrderFormProvider.notifier).setAccount(accounts.first);
                        },
                      );
                    },
                  ),
                  RsTextField(
                    name: 'amount',
                    editing: true,
                    required: true,
                    label: S.of(context).sum,
                    initialValue: order.cash?.amount.toString(),
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) {
                        return 'Введите корректную сумму';
                      }
                      final amount = double.tryParse(v);

                      if (amount == null) {
                        return 'Введите корректную сумму';
                      }

                      if (amount >= (formState.account?.currentBalance ?? 0)) {
                        return 'Сумма превышает остаток на счёте';
                      }

                      if (amount < (formState.order.banknotesTotal)) {
                        return 'Сумма монет и купюр превышает сумму заявки';
                      }

                      return null;
                    },
                    onSubmitted: (v) {
                      String changed = v ?? '';
                      changed = changed.replaceAll(',', '.');
                      final amount = double.tryParse(changed);
                      if (amount != null) {
                        ref.read(cashOrderFormProvider.notifier).setAmount(amount);
                      }
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: RsCheckbox(
                      name: 'cash-order-affirm',
                      enabled: true,
                      onChanged: ref.read(cashOrderFormProvider.notifier).setCashOrderAffirm,
                      title: Text(S.of(context).cashWithdrawalAgreementText, style: context.textSR),
                      initialValue: formProvider.value?.cashOrderAffirm,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: RsCheckbox(
                      name: 'bank-tariffs-affirm',
                      enabled: true,
                      title: Text(
                        S.of(context).agreedWithBankTariffs,
                        style: context.textSR,
                      ),
                      onChanged: ref.read(cashOrderFormProvider.notifier).setBankTariffsAffirm,
                      initialValue: formProvider.value?.bankTariffsAffirm,
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  BanknotesSelector(
                    banknotes: order.cash?.banknotes,
                    coins: order.cash?.coins,
                    onChange: ({
                      required List<Banknote> banknotes,
                      required List<Banknote> coins,
                    }) {
                      ref.read(cashOrderFormProvider.notifier).setBanknotes(
                            banknotes: banknotes,
                            coins: coins,
                          );
                    },
                  ),
                  const SizedBox(
                    height: 8,
                  ),
                  CashOrderTotalsPanel(
                    order: order,
                  ),
                ],
              ),
              RsPanel(
                title: S.of(context).withdrawalDirections,
                children: [
                  RsTextField(
                    name: 'withdrawalDirections',
                    required: true,
                    editing: true,
                    label: S.of(context).direction,
                    initialValue: order.cash?.direction,
                    onChanged: ref.read(cashOrderFormProvider.notifier).setOrderDirection,
                  ),
                ],
              ),
              RsPanel(
                title: S.of(context).dateAndPlaceOfIssue,
                children: [
                  RsTextField(
                    name: 'branchOfIssue',
                    label: S.of(context).bankBranch,
                    editing: true,
                    required: true,
                    readOnly: true,
                    isSearchField: true,
                    suffixIcon: Assets.icons.chevronDown.svg(),
                    initialValue: order.cash?.branch?.name ?? '',
                    openSearch: () {
                      showBranchSelector(
                        context,
                        initialSelection: order.cash?.branch,
                        onBranchSelected: ref.read(cashOrderFormProvider.notifier).setBankBranch,
                      );
                    },
                  ),
                  RsTextField(
                    name: 'addressOfIssue',
                    initialValue: order.cash?.branch?.address,
                    maxLines: 3,
                    editing: true,
                    readOnly: true,
                  ),
                  RsTextField(
                    name: 'withdrawalDate',
                    required: true,
                    label: S.of(context).issueDate,
                    editing: true,
                    isSearchField: true,
                    initialValue: formatShortDate(order.cash?.withdrawalDate),
                    suffixIcon: const Icon(Icons.calendar_month_outlined),
                    openSearch: () async {
                      final result = await showRsDatePickerDialog(
                        context,
                        initialDate: order.cash?.withdrawalDate,
                      );
                      if (result != null) {
                        ref.read(cashOrderFormProvider.notifier).setOrderWithdrawalDate(result);
                      }
                    },
                  ),
                ],
              ),
              RsPanel(
                title: S.of(context).recipient,
                children: [
                  RsTextField(
                    required: true,
                    name: 'representativeName',
                    editing: true,
                    label: S.of(context).fio,
                    initialValue: order.cash?.representativeName,
                    onChanged: ref.read(cashOrderFormProvider.notifier).setRepresentativeName,
                  ),
                ],
              ),
              RsPanel(
                title: S.of(context).passportRF,
                children: [
                  RsTextField(
                    required: true,
                    name: 'passportRF',
                    editing: true,
                    maxLines: 5,
                    minLines: 1,
                    label: S.of(context).passportInformation,
                    onChanged: ref.read(cashOrderFormProvider.notifier).setIdentityDocument,
                    initialValue: order.cash?.identityDocument,
                  ),
                ],
              ),
              const Padding(padding: EdgeInsets.symmetric(vertical: 82)),
            ],
          ),
        );
      },
      loading: () => const Center(
        child: CircularProgressIndicator(),
      ),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}
