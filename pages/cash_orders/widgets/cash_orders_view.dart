import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:altay/utils/collection_utils.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:intl/intl.dart';
import 'package:altay/utils/date_time_utils.dart';
import 'package:rstyle_components/rstyle_components.dart';

import 'package:altay/generated/assets.gen.dart';
import 'package:altay/models/currency_data.dart';

import 'package:altay/components/empty_view.dart';
import 'package:altay/generated/l10n.dart';

class CashOrdersView extends ConsumerWidget {
  const CashOrdersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orders = ref.watch(filteredCashOrdersProvider);

    return PagingListener(
        controller: orders,
        builder: (context, state, fetchNextPage) {
          return PagedSliverList<int, CashOrder>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate(
              firstPageErrorIndicatorBuilder: (context) => Text(
                'Error: ${state.error.toString()}',
                style: context.textSR.copyWith(
                  color: context.contentError,
                ),
              ),
              noItemsFoundIndicatorBuilder: (context) {
                final noResult = ref.read(filteredCashOrdersProvider).items?.isEmpty ?? true;
                final filter = ref.read(cashOrderFilterProvider);

                if (noResult) {
                  final title = !filter.isInitial
                      ? S.of(context).noCashRequestsFoundTitle
                      : S.of(context).noCashRequestsFoundSubtitle;
                  final subtitle =
                      !filter.isInitial ? S.of(context).checkProvidedData : S.of(context).allRequestsWillAppearHere;

                  return EmptyView(
                    title: title,
                    subtitle: subtitle,
                  );
                }
                return EmptyView(title: S.of(context).nothingFoundByParameters);
              },
              itemBuilder: (context, order, idx) {
                final orderCard = _CashOrderCard(order: order);

                final previousPayment = idx == 0 ? null : state.items?[idx - 1];

                if (previousPayment?.date.isSameDay(order.date) ?? false) {
                  return orderCard;
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
                      child: Text(
                        formatDateWithMonthAndYear(order.date),
                        style: context.textMM.copyWith(color: context.contentPrimary),
                      ),
                    ),
                    orderCard,
                  ],
                );
              },
            ),
          );
        });
  }
}

class _CashOrderCard extends StatelessWidget {
  final CashOrder order;

  const _CashOrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final format = NumberFormat("#,##0.00");
    CurrencyData? currencyData = CurrencyData.values.firstWhereOrNull((e) => e.code == order.cash?.currency);
    //TODO toUpperCase??
    final state = CashOrderState.values.firstWhere((e) {
      if (order.state.toLowerCase().contains('proccessing')) {
        return e.name == CashOrderState.WAIT_PROCESSING_BY_BANK.name ||
            e.name == CashOrderState.PROCESSING_BY_BANK.name;
      }
      return e.name == order.state.toUpperCase();
    });

    final inProcess = state.isInProcess;

    return Material(
      color: Colors.transparent,
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          context.beamToNamed('/cash-orders/${order.id}');
        },
        child: Padding(
          padding: const EdgeInsets.only(bottom: 32, left: 20, right: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.cash?.branch?.name ?? "",
                          style: context.textSM.copyWith(color: context.contentPrimary),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          '№${order.number}',
                          style: context.textXSR.copyWith(color: context.contentSecondary),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          order.cash?.branch?.address ?? "",
                          style: context.textXSR.copyWith(color: context.contentSecondary),
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  Text(
                    '${format.format(order.cash?.amount)} ${currencyData?.symbol ?? ""}',
                    style: context.textSM.copyWith(color: context.contentPrimary),
                  ),
                  if (inProcess)
                    Padding(
                      padding: const EdgeInsetsGeometry.only(left: 3),
                      child: Assets.icons.pending.svg(),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
