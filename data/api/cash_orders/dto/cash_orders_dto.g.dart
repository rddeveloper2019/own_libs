// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_orders_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CashOrdersDtoImpl _$$CashOrdersDtoImplFromJson(Map<String, dynamic> json) =>
    _$CashOrdersDtoImpl(
      hasMore: json['hasMore'] as bool,
      data: (json['data'] as List<dynamic>)
          .map((e) => CashOrder.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$CashOrdersDtoImplToJson(_$CashOrdersDtoImpl instance) =>
    <String, dynamic>{
      'hasMore': instance.hasMore,
      'data': instance.data,
    };

_$CashOrderCreationResponseDtoImpl _$$CashOrderCreationResponseDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CashOrderCreationResponseDtoImpl(
      id: json['id'] as String,
      number: json['number'] as String,
      state: json['state'] as String,
      accessRights: AccessRightsDto.fromJson(
          json['accessRights'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$CashOrderCreationResponseDtoImplToJson(
        _$CashOrderCreationResponseDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'number': instance.number,
      'state': instance.state,
      'accessRights': instance.accessRights,
    };

_$AccessRightsDtoImpl _$$AccessRightsDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$AccessRightsDtoImpl(
      canSign: json['canSign'] as bool?,
      canNotSignReason: json['canNotSignReason'] as String?,
      canEdit: json['canEdit'] as bool?,
      canNtEditReason: json['canNtEditReason'] as String?,
      canRevoke: json['canRevoke'] as bool?,
      canNotRevokeReason: json['canNotRevokeReason'] as String?,
      canDelete: json['canDelete'] as bool?,
      canNotDeleteReason: json['canNotDeleteReason'] as String?,
      canSendTicket: json['canSendTicket'] as bool?,
      canReCreate: json['canReCreate'] as bool?,
      canCreateTemplate: json['canCreateTemplate'] as bool?,
    );

Map<String, dynamic> _$$AccessRightsDtoImplToJson(
        _$AccessRightsDtoImpl instance) =>
    <String, dynamic>{
      'canSign': instance.canSign,
      'canNotSignReason': instance.canNotSignReason,
      'canEdit': instance.canEdit,
      'canNtEditReason': instance.canNtEditReason,
      'canRevoke': instance.canRevoke,
      'canNotRevokeReason': instance.canNotRevokeReason,
      'canDelete': instance.canDelete,
      'canNotDeleteReason': instance.canNotDeleteReason,
      'canSendTicket': instance.canSendTicket,
      'canReCreate': instance.canReCreate,
      'canCreateTemplate': instance.canCreateTemplate,
    };
