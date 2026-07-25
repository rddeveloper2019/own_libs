import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:altay/providers/client_data/current_client_provider.dart';
import 'package:altay/services/api_service.dart';
import 'package:altay/utils/pagination_utils.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:altay/data/api/cash_orders/cash_orders_api.dart';

import 'package:altay/models/cash_orders/cash_order.dart';

part 'cash_orders_provider.g.dart';

@riverpod
class CashOrderFilter extends _$CashOrderFilter {
  void setStatus(CashOrderState status) {
    state = state.copyWith(statusList: [...(state.statusList ?? []), status]);
  }

  void removeStatus(CashOrderState status) {
    state = state.copyWith(
      statusList: [
        for (final s in state.statusList ?? [])
          if (s != status) s
      ],
    );
  }

  void setAccount(int? accountId) {
    state = state.copyWith(accountId: accountId);
  }

  void setDateRange({DateTime? beginDate, DateTime? endDate}) {
    state = state.copyWith(beginDate: beginDate, endDate: endDate);
  }

  void setSearchText(String text) {
    state = state.copyWith(searchText: text.trim());
  }

  void resetFilter() {
    state = CashOrdersFilterSettings();
  }

  @override
  CashOrdersFilterSettings build() {
    return CashOrdersFilterSettings();
  }
}

@riverpod
RsPaginationController<CashOrder> filteredCashOrders(Ref ref) {
  final clientId = ref.watch(currentClientProvider).value?.id ?? 0;
  final service = CashOrdersHttpProvider();

  final controller = RsPaginationController(fetchPage: (int page) {
    final filter = ref.read(cashOrderFilterProvider);

    return service.getCashOrders(
      clientId: clientId,
      filter: filter.copyWith(position: page * filter.size).toJson(),
    );
  });

  ref.onDispose(() {
    controller.dispose();
  });

  ref.listen(cashOrderFilterProvider, (_, __) => controller.refresh());

  return controller;
}

@riverpod
class CashOrderDetail extends _$CashOrderDetail {
  final service = CashOrdersHttpProvider();
  final apiService = ApiService();

  CashOrderDetailState get currentState => state.valueOrNull ?? CashOrderDetailState.initial();

  void setViewState(CashOrderViewState viewState) {
    state = AsyncData(currentState.copyWith(viewState: viewState));
  }

  void copyOrder() {
    state = AsyncData(
      currentState.copyWith(
        viewState: CashOrderViewState.COPY,
        order: currentState.order.copyWith(id: CashOrderInitialId, state: 'NEW'),
      ),
    );
  }

  Future<void> resetSigning() async {
    await apiService.resetSign('${currentState.order.id}');
    load(currentState.order.id);
  }

  Future<void> deleteOrder() async {
    final clientId = ref.watch(currentClientProvider).value?.id ?? 0;

    await service.deleteOrder(
      id: '${currentState.order.id}',
      clientId: clientId,
    );
  }

  Future<void> load(int id) async {
    state = const AsyncLoading();

    try {
      final clientId = ref.watch(currentClientProvider).value?.id ?? 0;
      final order = await service.getCashOrder(id: id, clientId: clientId);

      state = AsyncData(
        currentState.copyWith(
          order: order,
          viewState: CashOrderViewState.VIEW,
        ),
      );
    } catch (error, stackTrace) {
      state = AsyncError(error, stackTrace);
    }
  }

  @override
  Future<CashOrderDetailState> build() async {
    return CashOrderDetailState.initial();
  }
}
