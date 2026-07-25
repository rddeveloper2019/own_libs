import 'package:altay/components/mixins/keyboard_fade_mixin.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/pages/cash_orders/widgets/cash_order_form.dart';
import 'package:altay/pages/cash_orders/widgets/cash_order_page_title.dart';
import 'package:altay/pages/cash_orders/views/cash_order_view.dart';
import 'package:altay/pages/cash_orders/widgets/cash_order_app_bar_actions.dart';
import 'package:altay/pages/cash_orders/widgets/cash_order_bottom_actions.dart';
import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:beamer/beamer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:altay/components/dialogs/actions_dialog.dart';

import 'package:altay/generated/l10n.dart';
import 'package:rstyle_components/rstyle_components.dart';

class CashOrderPage extends ConsumerStatefulWidget {
  final String? id;

  const CashOrderPage({
    super.key,
    this.id,
  });

  @override
  ConsumerState createState() => _CashOrderPageState();
}

class _CashOrderPageState extends ConsumerState<CashOrderPage> with KeyboardFadeMixin {
  final _formKey = GlobalKey<FormBuilderState>();

  @override
  void initState() {
    super.initState();
    _initView();
  }

  Future<void> _initView() async {
    if (widget.id != null) {
      Future.delayed(
        Duration.zero,
        () {
          ref.read(cashOrderDetailProvider.notifier).setViewState(CashOrderViewState.VIEW);
          ref.read(cashOrderDetailProvider.notifier).load(int.parse(widget.id!));
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderDetailsProvider = ref.watch(cashOrderDetailProvider);

    final viewState = orderDetailsProvider.value?.viewState;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;
        if (viewState != CashOrderViewState.VIEW) {
          ActionsDialog.showDeleteDialog(
            context: context,
            title: S.of(context).interruptRecordCreationTitle,
            subtitle: S.of(context).interruptRecordCreationSubtitle,
            deleteButtonText: S.of(context).interruptCreationButton,
            cancelButtonText: S.of(context).returnToCreationButton,
            onDelete: () {
              Navigator.of(context).pop();
              if (viewState == CashOrderViewState.EDIT) {
                ref.read(cashOrderDetailProvider.notifier).load(
                      int.parse(widget.id!),
                    );
              } else {
                ref.invalidate(filteredCashOrdersProvider);
              }
            },
          );
        } else {
          context.popToNamed('/cash-orders', replaceRouteInformation: true);
        }
      },
      child: Scaffold(
        appBar: AppBar(actions: const [CashOrderAppBarActions()]),
        body: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CashOrderPageTile(),
                Expanded(
                  child: orderDetailsProvider.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (error, stack) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Text(
                            '${(error as dynamic)?.error ?? error}',
                            style: TextStyle(color: context.contentError),
                          ),
                        ),
                      );
                    },
                    data: (state) {
                      final order = state.order;

                      return SingleChildScrollView(
                        child: switch (viewState) {
                          CashOrderViewState.VIEW => CashOrderView(
                              order: order,
                            ),
                          _ => CashOrderForm(
                              formKey: _formKey,
                            ),
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
            onKeyboardFade(
              CashOrderPageBottomActions(
                formKey: _formKey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
