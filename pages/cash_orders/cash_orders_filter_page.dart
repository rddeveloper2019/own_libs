import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:jiffy/jiffy.dart';
import 'package:rstyle_components/rstyle_components.dart';
import 'package:altay/components/buttons/customizable_background_button.dart';
import 'package:altay/components/buttons/styled_close_button.dart';
import 'package:altay/components/dialogs/date_picker.dart';
import 'package:altay/components/filter_account_display.dart';
import 'package:altay/generated/l10n.dart';
import 'package:altay/models/notification.dart';
import 'package:altay/providers/accounts/accounts_provider.dart';

import 'package:altay/models/cash_orders/cash_order.dart';

class CashOrdersFilterPage extends ConsumerStatefulWidget {
  const CashOrdersFilterPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _CashOrdersFilterPageState();
  }
}

class _CashOrdersFilterPageState extends ConsumerState<CashOrdersFilterPage> {
  String getSelected() {
    final filter = ref.read(cashOrderFilterProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monthAgo = Jiffy.parseFromDateTime(today).subtract(months: 1).dateTime;
    final weekAgo = Jiffy.parseFromDateTime(today).subtract(weeks: 1).dateTime;
    if (filter.beginDate == null || filter.endDate == null) {
      return 'none';
    }
    if (filter.beginDate == weekAgo && filter.endDate == today) {
      return 'week';
    }
    if (filter.beginDate == monthAgo && filter.endDate == today) {
      return 'month';
    }
    return 'other';
  }

  bool isStatusActive(CashOrderState status) {
    final filter = ref.read(cashOrderFilterProvider);
    return (filter.statusList ?? []).contains(status);
  }

  void setWeekAgo() {
    final notifier = ref.read(cashOrderFilterProvider.notifier);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final weekAgo = Jiffy.parseFromDateTime(today).subtract(weeks: 1).dateTime;

    notifier.setDateRange(beginDate: weekAgo, endDate: today);
  }

  void setMonthAgo() {
    final notifier = ref.read(cashOrderFilterProvider.notifier);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monthAgo = Jiffy.parseFromDateTime(today).subtract(months: 1).dateTime;
    notifier.setDateRange(beginDate: monthAgo, endDate: today);
  }

  bool datesSet() {
    if (getSelected() == 'other') return true;
    return false;
  }

  bool validateFilter() {
    final filter = ref.read(cashOrderFilterProvider);
    return !filter.isInitial;
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(cashOrderFilterProvider);
    final notifier = ref.watch(cashOrderFilterProvider.notifier);
    final accounts = ref.watch(allAccountsProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        actions: [StyledCloseButton(onClose: () => context.beamBack())],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).period,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(spacing: 8, children: [
                          RsChip(
                              selected: getSelected() == 'week',
                              label: S.of(context).week,
                              onSelected: (selected) {
                                setState(() {
                                  setWeekAgo();
                                });
                              }),
                          RsChip(
                              selected: getSelected() == 'month',
                              label: S.of(context).month,
                              onSelected: (selected) {
                                setState(() {
                                  setMonthAgo();
                                });
                              }),
                          CustomizableBackgroundButton(
                              onTap: () async {
                                final result = await showStyledDateRangePicker(
                                  context,
                                  initialDates: DateRange(
                                    beginDate: filter.beginDate,
                                    endDate: filter.endDate,
                                  ),
                                  showInitialDates: true,
                                );

                                if (result != null) {
                                  setState(() {
                                    notifier.setDateRange(beginDate: result.start, endDate: result.end);
                                  });
                                }
                              },
                              borderRadius: 100,
                              height: 32,
                              color: datesSet()
                                  ? Theme.of(context).colorScheme.onSurface
                                  : Theme.of(context).colorScheme.surface,
                              childAlignment: Alignment.centerLeft,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      datesSet()
                                          ? '${DateFormat.yMd().format(filter.beginDate!)} - ${DateFormat.yMd().format(filter.endDate!)}'
                                          : S.of(context).selectDates,
                                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                                          color: datesSet()
                                              ? Theme.of(context).colorScheme.onSecondary
                                              : Theme.of(context).colorScheme.onSurface),
                                    ),
                                    Icon(Icons.keyboard_arrow_down_outlined,
                                        color: datesSet()
                                            ? Theme.of(context).colorScheme.onSecondary
                                            : Theme.of(context).colorScheme.onSurface)
                                  ],
                                ),
                              )),
                        ])),
                    const SizedBox(
                      height: 32,
                    ),
                    Text(
                      S.of(context).state,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Wrap(
                      spacing: 4.0,
                      runSpacing: 4,
                      children: [
                        ...CashOrderState.values.map((status) => RsChip(
                            selected: isStatusActive(status),
                            label: S.of(context).cashOrderStatusName(status.toString()),
                            onSelected: (selected) {
                              if (isStatusActive(status)) {
                                notifier.removeStatus(status);
                              } else {
                                notifier.setStatus(status);
                              }
                            }))
                      ],
                    ),
                    const SizedBox(
                      height: 32,
                    ),
                    Text(
                      S.of(context).account,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    accounts.when(
                        error: (e, _) => SizedBox(height: 100, child: Center(child: Text(e.toString()))),
                        loading: () => SizedBox(
                              height: 100,
                              child: Center(
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).colorScheme.secondary,
                                ),
                              ),
                            ),
                        data: (data) => Column(
                              children: [
                                ...data.map((e) {
                                  return FilterAccountDisplay(
                                    account: e,
                                    onCheck: () {
                                      notifier.setAccount(e.id);
                                    },
                                    onUncheck: () {
                                      notifier.setAccount(null);
                                    },
                                    selected: filter.accountId == e.id,
                                  );
                                })
                              ],
                            )),
                    const SizedBox(
                      height: 150,
                    )
                  ],
                ),
              ),
            ),
          ),
          RsButtonBox(
            actions: [
              CustomizableBackgroundButton(
                  onTap: validateFilter()
                      ? () {
                          notifier.resetFilter();
                        }
                      : null,
                  height: 52,
                  color: context.backgroundTertiary,
                  borderRadius: 100,
                  child: Text(
                    S.of(context).reset,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: validateFilter() ? context.contentPrimary : context.contentDisabled,
                        ),
                  )),
              CustomizableBackgroundButton(
                  onTap: validateFilter()
                      ? () {
                          Navigator.of(context).pop();
                        }
                      : null,
                  height: 52,
                  color: validateFilter() ? context.brandPrimary : context.backgroundPrimary,
                  borderRadius: 100,
                  child: Text(
                    S.of(context).show,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          fontWeight: FontWeight.bold,
                          color: validateFilter() ? context.contentInvert : context.contentDisabled,
                        ),
                  )),
            ],
          ),
        ],
      ),
    );
  }
}
