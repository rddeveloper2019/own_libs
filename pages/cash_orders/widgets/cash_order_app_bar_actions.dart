import 'package:beamer/beamer.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:rstyle_components/components/src/rs_button.dart';
import 'package:share_plus/share_plus.dart';
import 'package:altay/components/dialogs/styled_general_dialog.dart';
import 'package:altay/generated/assets.gen.dart';
import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/providers/cash_orders/cash_orders_provider.dart';
import 'package:altay/components/overlays/loading_overlay.dart';
import 'package:altay/providers/api_service_provider.dart';
import 'package:altay/utils/snackbar_utils.dart';
import 'package:altay/generated/l10n.dart';
import 'package:altay/components/dialogs/actions_dialog.dart';
import 'package:altay/components/permissions_actions_menu.dart';
import 'package:altay/components/processing_history_display.dart';
import 'package:altay/providers/pay_control/pay_control_signing_provider.dart';

class CashOrderAppBarActions extends ConsumerWidget {
  const CashOrderAppBarActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderDetails = ref.watch(cashOrderDetailProvider);

    return orderDetails.when(
      error: (e, _) => const SizedBox.shrink(),
      loading: () => const SizedBox.shrink(),
      data: (state) {
        final order = state.order;
        final permissions = (order.permissions ?? []).where((p) => p.isAvailable).toList();
        if (state.viewState != CashOrderViewState.VIEW) {
          return const SizedBox.shrink();
        }

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            RsButton.icon(
              priority: RsButtonPriority.secondaryInvert,
              size: RsButtonSize.s,
              onPressed: () {
                showStyledGeneralDialog(
                  context,
                  PermissionsActionsMenu(
                    permissions: permissions,
                    onSign: () async {
                      final signer = ref.read(payControlSigningProvider.notifier);
                      final invalidate = ref.invalidate;
                      void redirect() => context.beamToNamed('/cash-orders/ccb-info');

                      LoadingOverlay.show(context);

                      try {
                        await signer.initSigning(
                          transactionType: SigningTransactionType.order,
                          docId: '${order.id}',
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
                    },
                    onRemoveSign: () async {
                      final notifier = ref.read(cashOrderDetailProvider.notifier).resetSigning;
                      final invalidate = ref.invalidate;
                      await ActionsDialog.showDeleteDialog(
                        context: context,
                        title: S.of(context).removeAllSignaturesConfirmTitle,
                        subtitle: S.of(context).removeAllSignaturesConfirmSubtitle,
                        deleteButtonText: S.of(context).removeAction,
                        onDelete: () async {
                          Navigator.of(context).pop();
                          LoadingOverlay.show(context);

                          try {
                            await notifier();
                            invalidate(cashOrderDetailProvider);
                            if (context.mounted) {
                              AppSnackBar.showSuccess(context, S.of(context).signaturesRemoved);
                            }
                          } on DioException catch (e) {
                            if (context.mounted) {
                              AppSnackBar.showError(context, e.error.toString());
                            }
                          } finally {
                            LoadingOverlay.hide();
                          }
                        },
                      );
                    },
                    onPrint: () async {
                      LoadingOverlay.show(context);
                      final file = await ref.read(pdfFileProvider(['${order.id}']).future);

                      try {
                        if (file != null) {
                          await SharePlus.instance.share(
                            ShareParams(
                              files: [file],
                              text: file.name,
                            ),
                          );
                        } else {
                          if (context.mounted) {
                            AppSnackBar.showError(context, S.of(context).errorLoadingFile);
                          }
                        }
                      } catch (e) {
                        if (context.mounted) {
                          AppSnackBar.showError(context, S.of(context).errorLoadingFile);
                        }
                      } finally {
                        LoadingOverlay.hide();
                      }
                    },
                    onEdit: () {
                      ref.read(cashOrderDetailProvider.notifier).setViewState(CashOrderViewState.EDIT);
                    },
                    onCopy: () {
                      ref.read(cashOrderDetailProvider.notifier).copyOrder();
                    },
                    onHistory: () async {
                      await showStyledGeneralDialog(context, ProcessingHistoryDisplay(id: '${order.id}'));
                    },
                    onDelete: () async {
                      final notifier = ref.read(cashOrderDetailProvider.notifier).deleteOrder;
                      final invalidate = ref.invalidate;
                      await ActionsDialog.showDeleteDialog(
                        context: context,
                        title: S.of(context).deleteRecordConfirmTitle,
                        subtitle: S.of(context).deleteRecordConfirmSubtitle,
                        onDelete: () async {
                          Navigator.of(context).pop();
                          LoadingOverlay.show(context);

                          try {
                            await notifier();
                            if (context.mounted) {
                              AppSnackBar.showSuccess(context, S.of(context).deleteSuccess);
                              context.popToNamed('/cash-orders', replaceRouteInformation: true);
                              invalidate(filteredCashOrdersProvider);
                            }
                          } on DioException {
                            if (context.mounted) {
                              AppSnackBar.showError(context, S.of(context).deleteFailure);
                            }
                          } finally {
                            LoadingOverlay.hide();
                          }
                        },
                      );
                    },
                  ),
                );
              },
              icon: const Icon(Icons.more_horiz_outlined),
            ),
            const SizedBox(width: 12),
            RsButton.icon(
              size: RsButtonSize.s,
              priority: RsButtonPriority.secondaryInvert,
              icon: Assets.icons.shareIcon.svg(),
              onPressed: () async {
                LoadingOverlay.show(context);
                try {
                  final file = await ref.read(pdfFileProvider(['${state.order.id}']).future);

                  if (file != null) {
                    await SharePlus.instance.share(
                      ShareParams(
                        files: [file],
                        text: file.name,
                      ),
                    );
                  } else {
                    if (context.mounted) {
                      AppSnackBar.showError(context, S.of(context).errorLoadingFile);
                    }
                  }
                } catch (e) {
                  if (context.mounted) {
                    AppSnackBar.showError(context, S.of(context).errorLoadingFile);
                  }
                } finally {
                  LoadingOverlay.hide();
                }
              },
            ),
          ],
        );
      },
    );
  }
}
