// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cash_order_form_provider.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$CashOrderFormState {
  CashOrder get order => throw _privateConstructorUsedError;
  bool get ignoreWarning => throw _privateConstructorUsedError;
  bool get isSaving => throw _privateConstructorUsedError;
  bool get bankTariffsAffirm => throw _privateConstructorUsedError;
  bool get cashOrderAffirm => throw _privateConstructorUsedError;
  CashOrderViewState get viewState => throw _privateConstructorUsedError;
  Account? get account => throw _privateConstructorUsedError;
  int? get branchId => throw _privateConstructorUsedError;
  int? get clientId => throw _privateConstructorUsedError;

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CashOrderFormStateCopyWith<CashOrderFormState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CashOrderFormStateCopyWith<$Res> {
  factory $CashOrderFormStateCopyWith(
          CashOrderFormState value, $Res Function(CashOrderFormState) then) =
      _$CashOrderFormStateCopyWithImpl<$Res, CashOrderFormState>;
  @useResult
  $Res call(
      {CashOrder order,
      bool ignoreWarning,
      bool isSaving,
      bool bankTariffsAffirm,
      bool cashOrderAffirm,
      CashOrderViewState viewState,
      Account? account,
      int? branchId,
      int? clientId});

  $CashOrderCopyWith<$Res> get order;
  $AccountCopyWith<$Res>? get account;
}

/// @nodoc
class _$CashOrderFormStateCopyWithImpl<$Res, $Val extends CashOrderFormState>
    implements $CashOrderFormStateCopyWith<$Res> {
  _$CashOrderFormStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? ignoreWarning = null,
    Object? isSaving = null,
    Object? bankTariffsAffirm = null,
    Object? cashOrderAffirm = null,
    Object? viewState = null,
    Object? account = freezed,
    Object? branchId = freezed,
    Object? clientId = freezed,
  }) {
    return _then(_value.copyWith(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as CashOrder,
      ignoreWarning: null == ignoreWarning
          ? _value.ignoreWarning
          : ignoreWarning // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      bankTariffsAffirm: null == bankTariffsAffirm
          ? _value.bankTariffsAffirm
          : bankTariffsAffirm // ignore: cast_nullable_to_non_nullable
              as bool,
      cashOrderAffirm: null == cashOrderAffirm
          ? _value.cashOrderAffirm
          : cashOrderAffirm // ignore: cast_nullable_to_non_nullable
              as bool,
      viewState: null == viewState
          ? _value.viewState
          : viewState // ignore: cast_nullable_to_non_nullable
              as CashOrderViewState,
      account: freezed == account
          ? _value.account
          : account // ignore: cast_nullable_to_non_nullable
              as Account?,
      branchId: freezed == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int?,
      clientId: freezed == clientId
          ? _value.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CashOrderCopyWith<$Res> get order {
    return $CashOrderCopyWith<$Res>(_value.order, (value) {
      return _then(_value.copyWith(order: value) as $Val);
    });
  }

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $AccountCopyWith<$Res>? get account {
    if (_value.account == null) {
      return null;
    }

    return $AccountCopyWith<$Res>(_value.account!, (value) {
      return _then(_value.copyWith(account: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$CashOrderFormStateImplCopyWith<$Res>
    implements $CashOrderFormStateCopyWith<$Res> {
  factory _$$CashOrderFormStateImplCopyWith(_$CashOrderFormStateImpl value,
          $Res Function(_$CashOrderFormStateImpl) then) =
      __$$CashOrderFormStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {CashOrder order,
      bool ignoreWarning,
      bool isSaving,
      bool bankTariffsAffirm,
      bool cashOrderAffirm,
      CashOrderViewState viewState,
      Account? account,
      int? branchId,
      int? clientId});

  @override
  $CashOrderCopyWith<$Res> get order;
  @override
  $AccountCopyWith<$Res>? get account;
}

/// @nodoc
class __$$CashOrderFormStateImplCopyWithImpl<$Res>
    extends _$CashOrderFormStateCopyWithImpl<$Res, _$CashOrderFormStateImpl>
    implements _$$CashOrderFormStateImplCopyWith<$Res> {
  __$$CashOrderFormStateImplCopyWithImpl(_$CashOrderFormStateImpl _value,
      $Res Function(_$CashOrderFormStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? order = null,
    Object? ignoreWarning = null,
    Object? isSaving = null,
    Object? bankTariffsAffirm = null,
    Object? cashOrderAffirm = null,
    Object? viewState = null,
    Object? account = freezed,
    Object? branchId = freezed,
    Object? clientId = freezed,
  }) {
    return _then(_$CashOrderFormStateImpl(
      order: null == order
          ? _value.order
          : order // ignore: cast_nullable_to_non_nullable
              as CashOrder,
      ignoreWarning: null == ignoreWarning
          ? _value.ignoreWarning
          : ignoreWarning // ignore: cast_nullable_to_non_nullable
              as bool,
      isSaving: null == isSaving
          ? _value.isSaving
          : isSaving // ignore: cast_nullable_to_non_nullable
              as bool,
      bankTariffsAffirm: null == bankTariffsAffirm
          ? _value.bankTariffsAffirm
          : bankTariffsAffirm // ignore: cast_nullable_to_non_nullable
              as bool,
      cashOrderAffirm: null == cashOrderAffirm
          ? _value.cashOrderAffirm
          : cashOrderAffirm // ignore: cast_nullable_to_non_nullable
              as bool,
      viewState: null == viewState
          ? _value.viewState
          : viewState // ignore: cast_nullable_to_non_nullable
              as CashOrderViewState,
      account: freezed == account
          ? _value.account
          : account // ignore: cast_nullable_to_non_nullable
              as Account?,
      branchId: freezed == branchId
          ? _value.branchId
          : branchId // ignore: cast_nullable_to_non_nullable
              as int?,
      clientId: freezed == clientId
          ? _value.clientId
          : clientId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class _$CashOrderFormStateImpl extends _CashOrderFormState {
  const _$CashOrderFormStateImpl(
      {required this.order,
      required this.ignoreWarning,
      required this.isSaving,
      required this.bankTariffsAffirm,
      required this.cashOrderAffirm,
      this.viewState = CashOrderViewState.NEW,
      this.account = null,
      this.branchId = null,
      this.clientId = null})
      : super._();

  @override
  final CashOrder order;
  @override
  final bool ignoreWarning;
  @override
  final bool isSaving;
  @override
  final bool bankTariffsAffirm;
  @override
  final bool cashOrderAffirm;
  @override
  @JsonKey()
  final CashOrderViewState viewState;
  @override
  @JsonKey()
  final Account? account;
  @override
  @JsonKey()
  final int? branchId;
  @override
  @JsonKey()
  final int? clientId;

  @override
  String toString() {
    return 'CashOrderFormState(order: $order, ignoreWarning: $ignoreWarning, isSaving: $isSaving, bankTariffsAffirm: $bankTariffsAffirm, cashOrderAffirm: $cashOrderAffirm, viewState: $viewState, account: $account, branchId: $branchId, clientId: $clientId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CashOrderFormStateImpl &&
            (identical(other.order, order) || other.order == order) &&
            (identical(other.ignoreWarning, ignoreWarning) ||
                other.ignoreWarning == ignoreWarning) &&
            (identical(other.isSaving, isSaving) ||
                other.isSaving == isSaving) &&
            (identical(other.bankTariffsAffirm, bankTariffsAffirm) ||
                other.bankTariffsAffirm == bankTariffsAffirm) &&
            (identical(other.cashOrderAffirm, cashOrderAffirm) ||
                other.cashOrderAffirm == cashOrderAffirm) &&
            (identical(other.viewState, viewState) ||
                other.viewState == viewState) &&
            (identical(other.account, account) || other.account == account) &&
            (identical(other.branchId, branchId) ||
                other.branchId == branchId) &&
            (identical(other.clientId, clientId) ||
                other.clientId == clientId));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      order,
      ignoreWarning,
      isSaving,
      bankTariffsAffirm,
      cashOrderAffirm,
      viewState,
      account,
      branchId,
      clientId);

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CashOrderFormStateImplCopyWith<_$CashOrderFormStateImpl> get copyWith =>
      __$$CashOrderFormStateImplCopyWithImpl<_$CashOrderFormStateImpl>(
          this, _$identity);
}

abstract class _CashOrderFormState extends CashOrderFormState {
  const factory _CashOrderFormState(
      {required final CashOrder order,
      required final bool ignoreWarning,
      required final bool isSaving,
      required final bool bankTariffsAffirm,
      required final bool cashOrderAffirm,
      final CashOrderViewState viewState,
      final Account? account,
      final int? branchId,
      final int? clientId}) = _$CashOrderFormStateImpl;
  const _CashOrderFormState._() : super._();

  @override
  CashOrder get order;
  @override
  bool get ignoreWarning;
  @override
  bool get isSaving;
  @override
  bool get bankTariffsAffirm;
  @override
  bool get cashOrderAffirm;
  @override
  CashOrderViewState get viewState;
  @override
  Account? get account;
  @override
  int? get branchId;
  @override
  int? get clientId;

  /// Create a copy of CashOrderFormState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CashOrderFormStateImplCopyWith<_$CashOrderFormStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
