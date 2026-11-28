import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/order_model.dart';
import 'package:megaladon/data/models/request/index_period_enum.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/orders/my/order_screen_my_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/status_picker.dart';

class FilterMyOrderBottomSheet extends StatefulWidget {
  const FilterMyOrderBottomSheet({super.key});

  @override
  State<FilterMyOrderBottomSheet> createState() =>
      _FilterMyOrderBottomSheetState();
}

class _FilterMyOrderBottomSheetState extends State<FilterMyOrderBottomSheet> {
  // Выбрать можно любой статус, кроме OrderStatus.nothing. «Все» — это
  // OrderStatus.values, как по умолчанию в OrderScreenMyState.
  static const _statusOptions = [
    OrderStatus.moderate,
    OrderStatus.active,
    OrderStatus.hasExecutor,
    OrderStatus.completed,
    OrderStatus.archive,
  ];
  static const _statusAll = OrderStatus.values;

  late CityPickerController _cityController;
  late CategoryPickerController _categoryController;
  late IndexPeriod _period;
  late OrderStatus? _status;

  void _back() {
    final cubit = context.read<OrderScreenMyCubit>();
    cubit.changeParams(cubit.state.params.copyWithNull(
        startRow: 0,
        last: _period,
        city: _cityController.value,
        category: _categoryController.value,
        statuses: StatusPickerController.resolve(_status, _statusAll)));
    context.router.pop(true);
  }

  void _reset() {
    _cityController.value = null;
    _categoryController.value = null;
    setState(() {
      _period = IndexPeriod.allTime;
      _status = null;
    });
  }

  @override
  void initState() {
    final params = context.read<OrderScreenMyCubit>().state.params;
    _cityController = CityPickerController(city: params.city);
    _categoryController = CategoryPickerController(category: params.category);
    _period = params.last;
    _status = StatusPickerController.seedFrom(params.statuses, _statusAll);
    super.initState();
  }

  @override
  void dispose() {
    _cityController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FilterSheetScaffold(
      title: l10n.filter,
      resetLabel: l10n.filter_reset,
      applyLabel: l10n.apply,
      onReset: _reset,
      onApply: _back,
      children: [
        CategoryPicker(
          kind: CategoryKind.service,
          label: l10n.category,
          controller: _categoryController,
          withNull: true,
        ),
        CityPicker(
          label: l10n.city,
          controller: _cityController,
          withNull: true,
        ),
        FilterSectionLabel(l10n.status),
        FilterChoiceChips<OrderStatus?>(
          values: const [null, ..._statusOptions],
          selected: _status,
          label: (s) => s == null ? l10n.all : s.localize(l10n),
          onSelected: (s) => setState(() => _status = s),
        ),
        FilterSectionLabel(l10n.last_period),
        FilterChoiceChips<IndexPeriod>(
          values: IndexPeriod.values,
          selected: _period,
          label: (p) => p.localize(l10n),
          onSelected: (p) => setState(() => _period = p),
        ),
      ],
    );
  }
}
