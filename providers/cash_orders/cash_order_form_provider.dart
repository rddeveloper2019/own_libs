import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/utils/collection_utils.dart';
import 'package:altay/data/api/cash_orders/cash_orders_api.dart';
import 'package:altay/data/api/cash_orders/dto/cash_orders_dto.dart';
import 'package:altay/models/account.dart';
import 'package:altay/models/banknote.dart';
import 'package:altay/models/reference.dart';
import 'package:altay/utils/date_time_utils.dart';

import '../accounts/accounts_provider.dart';
import '../client_data/current_client_provider.dart';
import '../dicts/branches_dict.dart';

import 'cash_orders_provider.dart';
part 'cash_order_form_provider.g.dart';
part 'cash_order_form_provider.freezed.dart';

@riverpod
class CashOrderForm extends _$CashOrderForm {
  final service = CashOrdersHttpProvider();

  CashOrderFormState get currentState => state.valueOrNull ?? CashOrderFormState.initial();

  void setBanknotes({
    required List<Banknote> banknotes,
    required List<Banknote> coins,
  }) {
    final cash = currentState.order.cash?.copyWith(banknotes: banknotes, coins: coins);
    final newOrder = currentState.order.copyWith(cash: cash);

    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setAccount(String accountNumber) {
    final accounts = ref.watch(allAccountsProvider).value;
    final Account? account = accounts?.firstWhereOrNull((a) => a.number == accountNumber);
    final cash = currentState.order.cash?.copyWith(accountNumber: accountNumber);
    final newOrder = currentState.order.copyWith(cash: cash);
    state = AsyncData(currentState.copyWith(order: newOrder, account: account));
  }

  void setBankBranch(BankBranch branch) {
    final cash = currentState.order.cash?.copyWith(branch: branch);
    final newOrder = currentState.order.copyWith(cash: cash);
    state = AsyncData(currentState.copyWith(order: newOrder, branchId: branch.id));
  }

  void setOrderWithdrawalDate(DateTime withdrawalDate) {
    final cash = currentState.order.cash?.copyWith(withdrawalDate: withdrawalDate);
    final newOrder = currentState.order.copyWith(cash: cash);
    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setOrderDirection(String? direction) {
    final cash = currentState.order.cash?.copyWith(direction: direction);
    final newOrder = currentState.order.copyWith(cash: cash);

    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setRepresentativeName(String? representativeName) {
    final cash = currentState.order.cash?.copyWith(representativeName: representativeName);
    final newOrder = currentState.order.copyWith(cash: cash);

    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setAmount(double amount) {
    final cash = currentState.order.cash?.copyWith(amount: amount);
    final newOrder = currentState.order.copyWith(cash: cash);

    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setIdentityDocument(String? identityDocument) {
    final cash = currentState.order.cash?.copyWith(identityDocument: identityDocument);
    final newOrder = currentState.order.copyWith(cash: cash);

    state = AsyncData(currentState.copyWith(order: newOrder));
  }

  void setBankTariffsAffirm(bool? value) {
    state = AsyncData(currentState.copyWith(bankTariffsAffirm: value ?? false));
  }

  void setCashOrderAffirm(bool? value) {
    state = AsyncData(currentState.copyWith(cashOrderAffirm: value ?? false));
  }

  void setIgnoreWarning() {
    state = AsyncData(currentState.copyWith(ignoreWarning: true));
  }

  void resetForm() {
    state = AsyncData(CashOrderFormState.initial().copyWith(
      clientId: currentState.clientId,
    ));
  }

  Future<({String id, bool canSign})?> createOrder() async {
    state = AsyncData(currentState.copyWith(isSaving: true));

    try {
      final result = await service.createOrder(body: currentState.toCashOrderFormDto());

      return (id: result.id, canSign: result.accessRights.canSign ?? false);
    } finally {
      state = AsyncData(currentState.copyWith(isSaving: false));
    }
  }

  Future<String> updateOrder() async {
    state = AsyncData(currentState.copyWith(isSaving: true));

    try {
      final result = await service.updateOrder(
        body: currentState.toCashOrderFormDto(),
        id: '${currentState.order.id}',
      );
      return result.id;
    } finally {
      state = AsyncData(currentState.copyWith(isSaving: false));
    }
  }

  @override
  Future<CashOrderFormState> build() async {
    final detailState = await ref.watch(cashOrderDetailProvider.future);
    final clientId = ref.read(currentClientProvider).value?.id ?? 0;

    final viewState = detailState.viewState;

    if (viewState == CashOrderViewState.NEW) {
      return CashOrderFormState.initial().copyWith(clientId: clientId);
    }

    if (viewState == CashOrderViewState.EDIT || viewState == CashOrderViewState.COPY) {
      final accounts = await ref.watch(allAccountsProvider.future);
      final branches = await ref.watch(clientBankBranchesProvider.future);

      final Account? account = accounts.firstWhereOrNull(
        (a) => a.number == detailState.order.cash?.accountNumber,
      );
      final BankBranch? branch = branches?.firstWhereOrNull(
        (a) => a.id == detailState.order.cash?.branch?.id,
      );
      final cash = detailState.order.cash?.copyWith(
        withdrawalDate: viewState == CashOrderViewState.COPY ? null : detailState.order.cash?.withdrawalDate,
      );

      final order = detailState.order.copyWith(
        date: viewState == CashOrderViewState.COPY ? DateTime.now() : detailState.order.date,
        cash: cash,
      );

      return CashOrderFormState.fromDetail(
        clientId: clientId,
        order: order,
        viewState: viewState,
        account: account,
        branchId: branch?.id,
      );
    }

    throw Exception('Invalid view state for form: $viewState');
  }
}

@freezed
class CashOrderFormState with _$CashOrderFormState {
  const factory CashOrderFormState({
    required CashOrder order,
    required bool ignoreWarning,
    required bool isSaving,
    required bool bankTariffsAffirm,
    required bool cashOrderAffirm,
    @Default(CashOrderViewState.NEW) CashOrderViewState viewState,
    @Default(null) Account? account,
    @Default(null) int? branchId,
    @Default(null) int? clientId,
  }) = _CashOrderFormState;

  const CashOrderFormState._();

  factory CashOrderFormState.initial() => CashOrderFormState(
        order: CashOrder.empty(),
        viewState: CashOrderViewState.NEW,
        bankTariffsAffirm: false,
        cashOrderAffirm: false,
        isSaving: false,
        ignoreWarning: false,
      );

  CashOrderFormDto toCashOrderFormDto() {
    return {
      "accountId": account!.id,
      "amount": order.cash?.amount,
      "banknotes": (order.cash?.banknotes ?? []).map((b) => {'id': b.id, 'number': b.number}).toList(),
      "coins": (order.cash?.coins ?? []).map((c) => {'id': c.id, 'number': c.number}).toList(),
      "branchId": order.cash?.branch?.id,
      "clientId": clientId,
      "date": formatDateToEmailsFilter(order.date),
      "direction": order.cash?.direction,
      "identityDocument": order.cash?.identityDocument,
      "ignoreWarning": ignoreWarning,
      "representativeName": order.cash?.representativeName,
      "withdrawalDate": formatDateToEmailsFilter(order.cash!.withdrawalDate)
    };
  }

  factory CashOrderFormState.fromDetail({
    required CashOrder order,
    required CashOrderViewState viewState,
    required int clientId,
    Account? account,
    int? branchId,
  }) =>
      CashOrderFormState(
        order: order,
        viewState: viewState,
        ignoreWarning: false,
        clientId: clientId,
        bankTariffsAffirm: true,
        cashOrderAffirm: true,
        isSaving: false,
        account: account,
        branchId: branchId,
      );
}
