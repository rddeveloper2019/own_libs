import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:altay/components/fields/search_field.dart';

import 'package:altay/providers/cash_orders/cash_orders_provider.dart';

import 'package:altay/utils/stream_utils.dart';

class CashOrdersSearchField extends ConsumerStatefulWidget {
  const CashOrdersSearchField({super.key});

  @override
  CashOrdersSearchFieldState createState() => CashOrdersSearchFieldState();
}

class CashOrdersSearchFieldState extends ConsumerState<CashOrdersSearchField> with DebounceSearchMixin {
  final controller = TextEditingController();
  late bool isNotEmpty;

  @override
  void initState() {
    super.initState();
    controller.text = ref.read(cashOrderFilterProvider).searchText ?? '';
    isNotEmpty = controller.text.isNotEmpty;
    controller.addListener(onChangeListener);
  }

  @override
  void dispose() {
    controller.removeListener(onChangeListener);
    controller.dispose();
    super.dispose();
  }

  @override
  void onSearch(String query) {
    ref.read(cashOrderFilterProvider.notifier).setSearchText(query);
  }

  void onChangeListener() {
    debounceSearchQuery(controller.text);
    isNotEmpty = controller.text.isNotEmpty;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return SearchField(
      controller: controller,
      onClear: isNotEmpty ? controller.clear : null,
    );
  }
}
