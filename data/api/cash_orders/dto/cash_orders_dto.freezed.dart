// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_orders_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CashOrdersDto _$CashOrdersDtoFromJson(Map<String, dynamic> json) {
  return _CashOrdersDto.fromJson(json);
}

/// @nodoc
mixin _$CashOrdersDto {
  bool get hasMore => throw _privateConstructorUsedError;
  List<CashOrder> get data => throw _privateConstructorUsedError;

  /// Serializes this CashOrdersDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CashOrdersDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashOrdersDtoCopyWith<CashOrdersDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashOrdersDtoCopyWith<$Res> {
  factory $CashOrdersDtoCopyWith(
          CashOrdersDto value, $Res Function(CashOrdersDto) then) =
      _$CashOrdersDtoCopyWithImpl<$Res, CashOrdersDto>;
  @useResult
  $Res call({bool hasMore, List<CashOrder> data});
}

/// @nodoc
class _$CashOrdersDtoCopyWithImpl<$Res, $Val extends CashOrdersDto>
    implements $CashOrdersDtoCopyWith<$Res> {
  _$CashOrdersDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashOrdersDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasMore = null,
    Object? data = null,
  }) {
    return _then(_value.copyWith(
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CashOrder>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CashOrdersDtoImplCopyWith<$Res>
    implements $CashOrdersDtoCopyWith<$Res> {
  factory _$$CashOrdersDtoImplCopyWith(
          _$CashOrdersDtoImpl value, $Res Function(_$CashOrdersDtoImpl) then) =
      __$$CashOrdersDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool hasMore, List<CashOrder> data});
}

/// @nodoc
class __$$CashOrdersDtoImplCopyWithImpl<$Res>
    extends _$CashOrdersDtoCopyWithImpl<$Res, _$CashOrdersDtoImpl>
    implements _$$CashOrdersDtoImplCopyWith<$Res> {
  __$$CashOrdersDtoImplCopyWithImpl(
      _$CashOrdersDtoImpl _value, $Res Function(_$CashOrdersDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashOrdersDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? hasMore = null,
    Object? data = null,
  }) {
    return _then(_$CashOrdersDtoImpl(
      hasMore: null == hasMore
          ? _value.hasMore
          : hasMore // ignore: cast_nullable_to_non_nullable
              as bool,
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<CashOrder>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashOrdersDtoImpl implements _CashOrdersDto {
  const _$CashOrdersDtoImpl(
      {required this.hasMore, required final List<CashOrder> data})
      : _data = data;

  factory _$CashOrdersDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CashOrdersDtoImplFromJson(json);

  @override
  final bool hasMore;
  final List<CashOrder> _data;
  @override
  List<CashOrder> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  String toString() {
    return 'CashOrdersDto(hasMore: $hasMore, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashOrdersDtoImpl &&
            (identical(other.hasMore, hasMore) || other.hasMore == hasMore) &&
            const DeepCollectionEquality().equals(other._data, _data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, hasMore, const DeepCollectionEquality().hash(_data));

  /// Create a copy of CashOrdersDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashOrdersDtoImplCopyWith<_$CashOrdersDtoImpl> get copyWith =>
      __$$CashOrdersDtoImplCopyWithImpl<_$CashOrdersDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashOrdersDtoImplToJson(
      this,
    );
  }
}

abstract class _CashOrdersDto
    implements CashOrdersDto, IPaginatedDTO<CashOrder> {
  const factory _CashOrdersDto(
      {required final bool hasMore,
      required final List<CashOrder> data}) = _$CashOrdersDtoImpl;

  factory _CashOrdersDto.fromJson(Map<String, dynamic> json) =
      _$CashOrdersDtoImpl.fromJson;

  @override
  bool get hasMore;
  @override
  List<CashOrder> get data;

  /// Create a copy of CashOrdersDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashOrdersDtoImplCopyWith<_$CashOrdersDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CashOrderCreationResponseDto _$CashOrderCreationResponseDtoFromJson(
    Map<String, dynamic> json) {
  return _CashOrderCreationResponseDto.fromJson(json);
}

/// @nodoc
mixin _$CashOrderCreationResponseDto {
  String get id => throw _privateConstructorUsedError;
  String get number => throw _privateConstructorUsedError;
  String get state => throw _privateConstructorUsedError;
  AccessRightsDto get accessRights => throw _privateConstructorUsedError;

  /// Serializes this CashOrderCreationResponseDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashOrderCreationResponseDtoCopyWith<CashOrderCreationResponseDto>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashOrderCreationResponseDtoCopyWith<$Res> {
  factory $CashOrderCreationResponseDtoCopyWith(
          CashOrderCreationResponseDto value,
          $Res Function(CashOrderCreationResponseDto) then) =
      _$CashOrderCreationResponseDtoCopyWithImpl<$Res,
          CashOrderCreationResponseDto>;
  @useResult
  $Res call(
      {String id, String number, String state, AccessRightsDto accessRights});

  $AccessRightsDtoCopyWith<$Res> get accessRights;
}

/// @nodoc
class _$CashOrderCreationResponseDtoCopyWithImpl<$Res,
        $Val extends CashOrderCreationResponseDto>
    implements $CashOrderCreationResponseDtoCopyWith<$Res> {
  _$CashOrderCreationResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
    Object? state = null,
    Object? accessRights = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      accessRights: null == accessRights
          ? _value.accessRights
          : accessRights // ignore: cast_nullable_to_non_nullable
              as AccessRightsDto,
    ) as $Val);
  }

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccessRightsDtoCopyWith<$Res> get accessRights {
    return $AccessRightsDtoCopyWith<$Res>(_value.accessRights, (value) {
      return _then(_value.copyWith(accessRights: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CashOrderCreationResponseDtoImplCopyWith<$Res>
    implements $CashOrderCreationResponseDtoCopyWith<$Res> {
  factory _$$CashOrderCreationResponseDtoImplCopyWith(
          _$CashOrderCreationResponseDtoImpl value,
          $Res Function(_$CashOrderCreationResponseDtoImpl) then) =
      __$$CashOrderCreationResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id, String number, String state, AccessRightsDto accessRights});

  @override
  $AccessRightsDtoCopyWith<$Res> get accessRights;
}

/// @nodoc
class __$$CashOrderCreationResponseDtoImplCopyWithImpl<$Res>
    extends _$CashOrderCreationResponseDtoCopyWithImpl<$Res,
        _$CashOrderCreationResponseDtoImpl>
    implements _$$CashOrderCreationResponseDtoImplCopyWith<$Res> {
  __$$CashOrderCreationResponseDtoImplCopyWithImpl(
      _$CashOrderCreationResponseDtoImpl _value,
      $Res Function(_$CashOrderCreationResponseDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? number = null,
    Object? state = null,
    Object? accessRights = null,
  }) {
    return _then(_$CashOrderCreationResponseDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      number: null == number
          ? _value.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
      state: null == state
          ? _value.state
          : state // ignore: cast_nullable_to_non_nullable
              as String,
      accessRights: null == accessRights
          ? _value.accessRights
          : accessRights // ignore: cast_nullable_to_non_nullable
              as AccessRightsDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CashOrderCreationResponseDtoImpl
    implements _CashOrderCreationResponseDto {
  const _$CashOrderCreationResponseDtoImpl(
      {required this.id,
      required this.number,
      required this.state,
      required this.accessRights});

  factory _$CashOrderCreationResponseDtoImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CashOrderCreationResponseDtoImplFromJson(json);

  @override
  final String id;
  @override
  final String number;
  @override
  final String state;
  @override
  final AccessRightsDto accessRights;

  @override
  String toString() {
    return 'CashOrderCreationResponseDto(id: $id, number: $number, state: $state, accessRights: $accessRights)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashOrderCreationResponseDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.number, number) || other.number == number) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.accessRights, accessRights) ||
                other.accessRights == accessRights));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, number, state, accessRights);

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashOrderCreationResponseDtoImplCopyWith<
          _$CashOrderCreationResponseDtoImpl>
      get copyWith => __$$CashOrderCreationResponseDtoImplCopyWithImpl<
          _$CashOrderCreationResponseDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CashOrderCreationResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _CashOrderCreationResponseDto
    implements CashOrderCreationResponseDto {
  const factory _CashOrderCreationResponseDto(
          {required final String id,
          required final String number,
          required final String state,
          required final AccessRightsDto accessRights}) =
      _$CashOrderCreationResponseDtoImpl;

  factory _CashOrderCreationResponseDto.fromJson(Map<String, dynamic> json) =
      _$CashOrderCreationResponseDtoImpl.fromJson;

  @override
  String get id;
  @override
  String get number;
  @override
  String get state;
  @override
  AccessRightsDto get accessRights;

  /// Create a copy of CashOrderCreationResponseDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashOrderCreationResponseDtoImplCopyWith<
          _$CashOrderCreationResponseDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

AccessRightsDto _$AccessRightsDtoFromJson(Map<String, dynamic> json) {
  return _AccessRightsDto.fromJson(json);
}

/// @nodoc
mixin _$AccessRightsDto {
  bool? get canSign => throw _privateConstructorUsedError;
  String? get canNotSignReason => throw _privateConstructorUsedError;
  bool? get canEdit => throw _privateConstructorUsedError;
  String? get canNtEditReason => throw _privateConstructorUsedError;
  bool? get canRevoke => throw _privateConstructorUsedError;
  String? get canNotRevokeReason => throw _privateConstructorUsedError;
  bool? get canDelete => throw _privateConstructorUsedError;
  String? get canNotDeleteReason => throw _privateConstructorUsedError;
  bool? get canSendTicket => throw _privateConstructorUsedError;
  bool? get canReCreate => throw _privateConstructorUsedError;
  bool? get canCreateTemplate => throw _privateConstructorUsedError;

  /// Serializes this AccessRightsDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AccessRightsDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AccessRightsDtoCopyWith<AccessRightsDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AccessRightsDtoCopyWith<$Res> {
  factory $AccessRightsDtoCopyWith(
          AccessRightsDto value, $Res Function(AccessRightsDto) then) =
      _$AccessRightsDtoCopyWithImpl<$Res, AccessRightsDto>;
  @useResult
  $Res call(
      {bool? canSign,
      String? canNotSignReason,
      bool? canEdit,
      String? canNtEditReason,
      bool? canRevoke,
      String? canNotRevokeReason,
      bool? canDelete,
      String? canNotDeleteReason,
      bool? canSendTicket,
      bool? canReCreate,
      bool? canCreateTemplate});
}

/// @nodoc
class _$AccessRightsDtoCopyWithImpl<$Res, $Val extends AccessRightsDto>
    implements $AccessRightsDtoCopyWith<$Res> {
  _$AccessRightsDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AccessRightsDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canSign = freezed,
    Object? canNotSignReason = freezed,
    Object? canEdit = freezed,
    Object? canNtEditReason = freezed,
    Object? canRevoke = freezed,
    Object? canNotRevokeReason = freezed,
    Object? canDelete = freezed,
    Object? canNotDeleteReason = freezed,
    Object? canSendTicket = freezed,
    Object? canReCreate = freezed,
    Object? canCreateTemplate = freezed,
  }) {
    return _then(_value.copyWith(
      canSign: freezed == canSign
          ? _value.canSign
          : canSign // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotSignReason: freezed == canNotSignReason
          ? _value.canNotSignReason
          : canNotSignReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canEdit: freezed == canEdit
          ? _value.canEdit
          : canEdit // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNtEditReason: freezed == canNtEditReason
          ? _value.canNtEditReason
          : canNtEditReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canRevoke: freezed == canRevoke
          ? _value.canRevoke
          : canRevoke // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotRevokeReason: freezed == canNotRevokeReason
          ? _value.canNotRevokeReason
          : canNotRevokeReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canDelete: freezed == canDelete
          ? _value.canDelete
          : canDelete // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotDeleteReason: freezed == canNotDeleteReason
          ? _value.canNotDeleteReason
          : canNotDeleteReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canSendTicket: freezed == canSendTicket
          ? _value.canSendTicket
          : canSendTicket // ignore: cast_nullable_to_non_nullable
              as bool?,
      canReCreate: freezed == canReCreate
          ? _value.canReCreate
          : canReCreate // ignore: cast_nullable_to_non_nullable
              as bool?,
      canCreateTemplate: freezed == canCreateTemplate
          ? _value.canCreateTemplate
          : canCreateTemplate // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AccessRightsDtoImplCopyWith<$Res>
    implements $AccessRightsDtoCopyWith<$Res> {
  factory _$$AccessRightsDtoImplCopyWith(_$AccessRightsDtoImpl value,
          $Res Function(_$AccessRightsDtoImpl) then) =
      __$$AccessRightsDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {bool? canSign,
      String? canNotSignReason,
      bool? canEdit,
      String? canNtEditReason,
      bool? canRevoke,
      String? canNotRevokeReason,
      bool? canDelete,
      String? canNotDeleteReason,
      bool? canSendTicket,
      bool? canReCreate,
      bool? canCreateTemplate});
}

/// @nodoc
class __$$AccessRightsDtoImplCopyWithImpl<$Res>
    extends _$AccessRightsDtoCopyWithImpl<$Res, _$AccessRightsDtoImpl>
    implements _$$AccessRightsDtoImplCopyWith<$Res> {
  __$$AccessRightsDtoImplCopyWithImpl(
      _$AccessRightsDtoImpl _value, $Res Function(_$AccessRightsDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of AccessRightsDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? canSign = freezed,
    Object? canNotSignReason = freezed,
    Object? canEdit = freezed,
    Object? canNtEditReason = freezed,
    Object? canRevoke = freezed,
    Object? canNotRevokeReason = freezed,
    Object? canDelete = freezed,
    Object? canNotDeleteReason = freezed,
    Object? canSendTicket = freezed,
    Object? canReCreate = freezed,
    Object? canCreateTemplate = freezed,
  }) {
    return _then(_$AccessRightsDtoImpl(
      canSign: freezed == canSign
          ? _value.canSign
          : canSign // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotSignReason: freezed == canNotSignReason
          ? _value.canNotSignReason
          : canNotSignReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canEdit: freezed == canEdit
          ? _value.canEdit
          : canEdit // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNtEditReason: freezed == canNtEditReason
          ? _value.canNtEditReason
          : canNtEditReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canRevoke: freezed == canRevoke
          ? _value.canRevoke
          : canRevoke // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotRevokeReason: freezed == canNotRevokeReason
          ? _value.canNotRevokeReason
          : canNotRevokeReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canDelete: freezed == canDelete
          ? _value.canDelete
          : canDelete // ignore: cast_nullable_to_non_nullable
              as bool?,
      canNotDeleteReason: freezed == canNotDeleteReason
          ? _value.canNotDeleteReason
          : canNotDeleteReason // ignore: cast_nullable_to_non_nullable
              as String?,
      canSendTicket: freezed == canSendTicket
          ? _value.canSendTicket
          : canSendTicket // ignore: cast_nullable_to_non_nullable
              as bool?,
      canReCreate: freezed == canReCreate
          ? _value.canReCreate
          : canReCreate // ignore: cast_nullable_to_non_nullable
              as bool?,
      canCreateTemplate: freezed == canCreateTemplate
          ? _value.canCreateTemplate
          : canCreateTemplate // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AccessRightsDtoImpl implements _AccessRightsDto {
  const _$AccessRightsDtoImpl(
      {this.canSign,
      this.canNotSignReason,
      this.canEdit,
      this.canNtEditReason,
      this.canRevoke,
      this.canNotRevokeReason,
      this.canDelete,
      this.canNotDeleteReason,
      this.canSendTicket,
      this.canReCreate,
      this.canCreateTemplate});

  factory _$AccessRightsDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AccessRightsDtoImplFromJson(json);

  @override
  final bool? canSign;
  @override
  final String? canNotSignReason;
  @override
  final bool? canEdit;
  @override
  final String? canNtEditReason;
  @override
  final bool? canRevoke;
  @override
  final String? canNotRevokeReason;
  @override
  final bool? canDelete;
  @override
  final String? canNotDeleteReason;
  @override
  final bool? canSendTicket;
  @override
  final bool? canReCreate;
  @override
  final bool? canCreateTemplate;

  @override
  String toString() {
    return 'AccessRightsDto(canSign: $canSign, canNotSignReason: $canNotSignReason, canEdit: $canEdit, canNtEditReason: $canNtEditReason, canRevoke: $canRevoke, canNotRevokeReason: $canNotRevokeReason, canDelete: $canDelete, canNotDeleteReason: $canNotDeleteReason, canSendTicket: $canSendTicket, canReCreate: $canReCreate, canCreateTemplate: $canCreateTemplate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AccessRightsDtoImpl &&
            (identical(other.canSign, canSign) || other.canSign == canSign) &&
            (identical(other.canNotSignReason, canNotSignReason) ||
                other.canNotSignReason == canNotSignReason) &&
            (identical(other.canEdit, canEdit) || other.canEdit == canEdit) &&
            (identical(other.canNtEditReason, canNtEditReason) ||
                other.canNtEditReason == canNtEditReason) &&
            (identical(other.canRevoke, canRevoke) ||
                other.canRevoke == canRevoke) &&
            (identical(other.canNotRevokeReason, canNotRevokeReason) ||
                other.canNotRevokeReason == canNotRevokeReason) &&
            (identical(other.canDelete, canDelete) ||
                other.canDelete == canDelete) &&
            (identical(other.canNotDeleteReason, canNotDeleteReason) ||
                other.canNotDeleteReason == canNotDeleteReason) &&
            (identical(other.canSendTicket, canSendTicket) ||
                other.canSendTicket == canSendTicket) &&
            (identical(other.canReCreate, canReCreate) ||
                other.canReCreate == canReCreate) &&
            (identical(other.canCreateTemplate, canCreateTemplate) ||
                other.canCreateTemplate == canCreateTemplate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      canSign,
      canNotSignReason,
      canEdit,
      canNtEditReason,
      canRevoke,
      canNotRevokeReason,
      canDelete,
      canNotDeleteReason,
      canSendTicket,
      canReCreate,
      canCreateTemplate);

  /// Create a copy of AccessRightsDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AccessRightsDtoImplCopyWith<_$AccessRightsDtoImpl> get copyWith =>
      __$$AccessRightsDtoImplCopyWithImpl<_$AccessRightsDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AccessRightsDtoImplToJson(
      this,
    );
  }
}

abstract class _AccessRightsDto implements AccessRightsDto {
  const factory _AccessRightsDto(
      {final bool? canSign,
      final String? canNotSignReason,
      final bool? canEdit,
      final String? canNtEditReason,
      final bool? canRevoke,
      final String? canNotRevokeReason,
      final bool? canDelete,
      final String? canNotDeleteReason,
      final bool? canSendTicket,
      final bool? canReCreate,
      final bool? canCreateTemplate}) = _$AccessRightsDtoImpl;

  factory _AccessRightsDto.fromJson(Map<String, dynamic> json) =
      _$AccessRightsDtoImpl.fromJson;

  @override
  bool? get canSign;
  @override
  String? get canNotSignReason;
  @override
  bool? get canEdit;
  @override
  String? get canNtEditReason;
  @override
  bool? get canRevoke;
  @override
  String? get canNotRevokeReason;
  @override
  bool? get canDelete;
  @override
  String? get canNotDeleteReason;
  @override
  bool? get canSendTicket;
  @override
  bool? get canReCreate;
  @override
  bool? get canCreateTemplate;

  /// Create a copy of AccessRightsDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AccessRightsDtoImplCopyWith<_$AccessRightsDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
