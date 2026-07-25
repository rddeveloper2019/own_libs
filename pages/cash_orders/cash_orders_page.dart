import 'package:altay/pages/cash_orders/widgets/cash_orders_view.dart';
import 'package:altay/pages/cash_orders/widgets/cash_orders_search_field.dart';
import 'package:altay/providers/accounts/accounts_provider.dart';
import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:rstyle_components/rstyle_components.dart';
import 'package:altay/components/buttons/filter_button.dart';
import 'package:altay/utils/stream_utils.dart';
import 'package:altay/generated/l10n.dart';
import 'cash_orders_filter_page.dart';

class CashOrdersPage extends ConsumerStatefulWidget {
  const CashOrdersPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _CashOrdersPageState();
  }
}

class _CashOrdersPageState extends ConsumerState with DebounceSearchMixin {
  final _filterScrollController = ScrollController(keepScrollOffset: true);

  @override
  void initState() {
    super.initState();

    Future.delayed(Duration.zero, () {
      ref.read(filteredCashOrdersProvider).fetchNextPage();
      ref.invalidate(allAccountsProvider);
    });
  }

  @override
  void dispose() {
    _filterScrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    S.of(context).cashWithdrawalRequests,
                    style: context.h2,
                  ),
                ),
              ),
              const SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
              RsSliverDefaultContainer(
                headerPadding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 32),
                height: 100,
                header: Row(
                  spacing: 20,
                  children: [
                    const Expanded(
                      child: CashOrdersSearchField(),
                    ),
                    FilterButton(
                      onPressed: () => context.beamToNamed('/cash-orders/filter'),
                    ),
                  ],
                ),
                body: const CashOrdersView(),
              ),
              const SliverPadding(padding: EdgeInsets.symmetric(vertical: 60)),
            ],
          ),
          RsButtonBox(
            actions: [
              RsButton.text(
                caption: S.of(context).orderCash, // S.of(context).createDocument,
                expands: true,
                onPressed: () => context.beamToNamed('/cash-orders/create'),
              )
            ],
          ),
        ],
      ),
    );
  }

  @override
  void onSearch(String query) {}
}
