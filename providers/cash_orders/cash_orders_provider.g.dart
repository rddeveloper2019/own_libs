// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_orders_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$filteredCashOrdersHash() =>
    r'c2b77f3f29988fb4c875b5938377f72a03042a7d';

/// See also [filteredCashOrders].
@ProviderFor(filteredCashOrders)
final filteredCashOrdersProvider =
    AutoDisposeProvider<RsPaginationController<CashOrder>>.internal(
  filteredCashOrders,
  name: r'filteredCashOrdersProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$filteredCashOrdersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef FilteredCashOrdersRef
    = AutoDisposeProviderRef<RsPaginationController<CashOrder>>;
String _$cashOrderFilterHash() => r'7b96a346d838bcded1947da916a9db07e937afec';

/// See also [CashOrderFilter].
@ProviderFor(CashOrderFilter)
final cashOrderFilterProvider = AutoDisposeNotifierProvider<CashOrderFilter,
    CashOrdersFilterSettings>.internal(
  CashOrderFilter.new,
  name: r'cashOrderFilterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$cashOrderFilterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CashOrderFilter = AutoDisposeNotifier<CashOrdersFilterSettings>;
String _$cashOrderDetailHash() => r'b1ebe8e3e7f5dd7e91aff2cd8f9d505a141b7f98';

/// See also [CashOrderDetail].
@ProviderFor(CashOrderDetail)
final cashOrderDetailProvider = AutoDisposeAsyncNotifierProvider<
    CashOrderDetail, CashOrderDetailState>.internal(
  CashOrderDetail.new,
  name: r'cashOrderDetailProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$cashOrderDetailHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CashOrderDetail = AutoDisposeAsyncNotifier<CashOrderDetailState>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
