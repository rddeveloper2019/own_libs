import 'package:altay/models/cash_orders/cash_order.dart';
import 'package:altay/utils/pagination_utils.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_orders_dto.g.dart';

part 'cash_orders_dto.freezed.dart';

@freezed
class CashOrdersDto with _$CashOrdersDto implements IPaginatedDTO<CashOrder> {
  @Implements<IPaginatedDTO<CashOrder>>()
  const factory CashOrdersDto({
    required bool hasMore,
    required List<CashOrder> data,
  }) = _CashOrdersDto;

  factory CashOrdersDto.fromJson(Map<String, dynamic> json) => _$CashOrdersDtoFromJson(json);
}

typedef CashOrderFormDto = Map<String, dynamic>;

@freezed
class CashOrderCreationResponseDto with _$CashOrderCreationResponseDto {
  const factory CashOrderCreationResponseDto({
    required String id,
    required String number,
    required String state,
    required AccessRightsDto accessRights,
  }) = _CashOrderCreationResponseDto;

  factory CashOrderCreationResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CashOrderCreationResponseDtoFromJson(json);
}

@freezed
class AccessRightsDto with _$AccessRightsDto {
  const factory AccessRightsDto({
    bool? canSign,
    String? canNotSignReason,
    bool? canEdit,
    String? canNtEditReason,
    bool? canRevoke,
    String? canNotRevokeReason,
    bool? canDelete,
    String? canNotDeleteReason,
    bool? canSendTicket,
    bool? canReCreate,
    bool? canCreateTemplate,
  }) = _AccessRightsDto;

  factory AccessRightsDto.fromJson(Map<String, dynamic> json) => _$AccessRightsDtoFromJson(json);
}
