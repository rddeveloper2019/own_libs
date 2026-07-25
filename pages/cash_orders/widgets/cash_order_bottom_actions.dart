import 'package:beamer/beamer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rstyle_components/components/src/rs_button.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:altay/providers/pay_control/pay_control_signing_provider.dart';
import 'package:altay/generated/l10n.dart';
import 'package:altay/components/overlays/loading_overlay.dart';
import 'package:altay/utils/snackbar_utils.dart';
import 'package:altay/providers/cash_orders/cash_order_form_provider.dart';

import 'package:altay/components/dialogs/actions_dialog.dart';

class CashOrderPageBottomActions extends ConsumerStatefulWidget {
  const CashOrderPageBottomActions({
    super.key,
    required this.formKey,
  });

  final GlobalKey<FormBuilderState> formKey;

  @override
  CashOrderPageBottomActionsState createState() => CashOrderPageBottomActionsState();
}

class CashOrderPageBottomActionsState extends ConsumerState<CashOrderPageBottomActions> {
  bool _skipFormAlert = false;

  Future<void> redirectToOrderView(String id) async {
    ref.read(cashOrderDetailProvider.notifier).setViewState(CashOrderViewState.VIEW);
    await ref.read(cashOrderDetailProvider.notifier).load(int.parse(id));
    ref.invalidate(filteredCashOrdersProvider);
  }

  @override
  Widget build(BuildContext context) {
    final orderDetailsProvider = ref.watch(cashOrderDetailProvider);
    final formProviderState = ref.watch(cashOrderFormProvider).value;
    final viewState = orderDetailsProvider.value?.viewState;

    final isDisabled = viewState == CashOrderViewState.VIEW
        ? false
        : (formProviderState?.isSaving ?? false) ||
            !(formProviderState?.cashOrderAffirm ?? false) ||
            !(formProviderState?.bankTariffsAffirm ?? false);

    final order = orderDetailsProvider.value?.order;

    final canSign = order?.canSign ?? false;
    print(viewState);

    Future<void> updateOrder() async {
      final id = await ref.read(cashOrderFormProvider.notifier).updateOrder();
      if (context.mounted) {
        AppSnackBar.showSuccess(context, 'Изменения сохранены');
      }
      redirectToOrderView(id);
    }

    Future<void> saveOrder() async {
      LoadingOverlay.show(context);

      try {
        final result = await ref.read(cashOrderFormProvider.notifier).createOrder();

        if (result?.id != null) {
          redirectToOrderView(result!.id);
          AppSnackBar.showSuccess(context, 'Изменения сохранены');
        } else {
          throw 'Неизвестная ошибка';
        }
      } on DioException catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(
            context,
            e.error?.toString() ?? e.message ?? S.of(context).unknownError,
          );
        }
      } catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(context, e.toString());
        }
      } finally {
        LoadingOverlay.hide();
      }
    }

    Future<void> sign(String? orderId) async {
      final signer = ref.read(payControlSigningProvider.notifier);
      final invalidate = ref.invalidate;
      void redirect() => context.beamToNamed('/cash-orders/ccb-info');

      LoadingOverlay.show(context);

      try {
        if (orderId == null) {
          return;
        }

        await signer.initSigning(
          transactionType: SigningTransactionType.order,
          docId: orderId,
        );

        redirect();
        invalidate(cashOrderDetailProvider);
      } on DioException catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(
            context,
            e.error?.toString() ?? e.message ?? S.of(context).unknownError,
          );
        }
      } catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(context, e.toString());
        }
      } finally {
        LoadingOverlay.hide();
      }
    }

    Future<({String id, bool canSign})?> createOrder() async {
      LoadingOverlay.show(context);

      try {
        return await ref.read(cashOrderFormProvider.notifier).createOrder();
      } on DioException catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(
            context,
            e.error?.toString() ?? e.message ?? S.of(context).unknownError,
          );
        }
      } catch (e) {
        if (context.mounted) {
          AppSnackBar.showError(context, e.toString());
        }
      } finally {
        LoadingOverlay.hide();
      }
      return null;
    }

    Future<void> showConfirmSaveDialog() async {
      ActionsDialog.show(
        context: context,
        title: 'Есть замечания к документу',
        subtitle: 'Вернитесь к работе над документом или сохраните его в черновиках.',
        actions: [
          RsButton.text(
            caption: 'Вернуться к заполнению',
            expands: true,
            onPressed: Navigator.of(context).pop,
            priority: RsButtonPriority.primary,
          ),
          RsButton.text(
            caption: 'Сохранить как черновик',
            expands: true,
            onPressed: () {
              Navigator.of(context).pop();
              ref.read(cashOrderFormProvider.notifier).setIgnoreWarning();
              saveOrder();
            },
            priority: RsButtonPriority.secondaryInvert,
          ),
        ],
      );
    }

    Future<void> submitForm() async {
      final isValid = widget.formKey.currentState!.saveAndValidate();
      final ignoreWarning = ref.read(cashOrderFormProvider).value?.ignoreWarning ?? false;

      if (!isValid && !ignoreWarning && !_skipFormAlert) {
        setState(() {
          _skipFormAlert = true;
        });
        await showConfirmSaveDialog();
        return;
      }

      if (isValid) {
        viewState == CashOrderViewState.EDIT ? await updateOrder() : await saveOrder();
      }
    }

    final List<Widget> actions = [];

    if (viewState == CashOrderViewState.VIEW && canSign) {
      actions.add(
        RsButton.text(
          caption: S.of(context).sign,
          expands: true,
          onPressed: isDisabled
              ? null
              : () async {
                  await sign('${order?.id}');
                },
        ),
      );
    }

    if (viewState == CashOrderViewState.NEW || viewState == CashOrderViewState.COPY) {
      actions.add(
        RsButton.text(
          caption: S.of(context).sign,
          expands: true,
          onPressed: isDisabled
              ? null
              : () async {
                  final result = await createOrder();
                  if (result != null && result.canSign) {
                    await sign(result.id);
                  }
                },
        ),
      );
    }

    if (viewState != CashOrderViewState.VIEW) {
      actions.add(
        RsButton.text(
          caption: S.of(context).save,
          expands: true,
          onPressed: isDisabled ? null : submitForm,
          priority: actions.isEmpty ? RsButtonPriority.primary : RsButtonPriority.secondaryInvert,
        ),
      );
    }

    return RsButtonBox(
      axis: Axis.vertical,
      actions: actions,
    );
  }
}
