import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/order_model.dart';
import 'package:megaladon/data/models/request/index_period_enum.dart';
import 'package:megaladon/data/models/request/params/index/order_index_request_params.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/orders/main/order_screen_main_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/field/number_field.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/status_picker.dart';

class FilterOrderBottomSheet extends StatefulWidget {
  const FilterOrderBottomSheet({super.key});

  Future<bool?> show(BuildContext context) => showSheet<bool>(context, this);

  @override
  State<FilterOrderBottomSheet> createState() => _FilterOrderBottomSheetState();
}

class _FilterOrderBottomSheetState extends State<FilterOrderBottomSheet> {
  static const _statusOptions = [
    OrderStatus.active,
    OrderStatus.hasExecutor,
    OrderStatus.completed,
  ];
  static const _defaults = OrderIndexRequestParams();

  late TextEditingController _queryController;
  late TextEditingController _budgetFromController;
  late TextEditingController _budgetToController;
  late TextEditingController _daysController;
  late CityPickerController _cityController;
  late CategoryPickerController _categoryController;
  late IndexPeriod _period;
  late OrderStatus? _status;
  late bool _withoutOffers;

  void _back() {
    final cubit = context.read<OrderScreenMainCubit>();
    cubit.changeParams(cubit.state.params.copyWithNull(
        startRow: 0,
        last: _period,
        city: _cityController.value,
        category: _categoryController.value,
        statuses: StatusPickerController.resolve(_status, _statusOptions),
        query: _queryController.text,
        priceMin: int.tryParse(_budgetFromController.text),
        priceMax: int.tryParse(_budgetToController.text),
        executionDaysMax: int.tryParse(_daysController.text),
        withoutOffers: _withoutOffers));
    context.router.pop(true);
  }

  void _reset() {
    _queryController.clear();
    _budgetFromController.clear();
    _budgetToController.clear();
    _daysController.clear();
    _cityController.value = null;
    _categoryController.value = null;
    setState(() {
      _period = _defaults.last;
      _status = null;
      _withoutOffers = _defaults.withoutOffers;
    });
  }

  @override
  void initState() {
    final params = context.read<OrderScreenMainCubit>().state.params;
    _queryController = TextEditingController(text: params.query ?? '');
    _budgetFromController =
        TextEditingController(text: params.priceMin?.toString() ?? '');
    _budgetToController =
        TextEditingController(text: params.priceMax?.toString() ?? '');
    _daysController =
        TextEditingController(text: params.executionDaysMax?.toString() ?? '');
    _cityController = CityPickerController(city: params.city);
    _categoryController = CategoryPickerController(category: params.category);
    _period = params.last;
    _status = StatusPickerController.seedFrom(params.statuses, _statusOptions);
    _withoutOffers = params.withoutOffers;
    super.initState();
  }

  @override
  void dispose() {
    _queryController.dispose();
    _budgetFromController.dispose();
    _budgetToController.dispose();
    _daysController.dispose();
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
        TextFieldApp(
          controller: _queryController,
          hintText: l10n.filter_search_hint,
        ),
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
        FilterSectionLabel(l10n.filter_budget),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: NumberFieldApp(
                  controller: _budgetFromController, label: l10n.from),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: NumberFieldApp(
                  controller: _budgetToController, label: l10n.to),
            ),
          ],
        ),
        NumberFieldApp(
          controller: _daysController,
          label: l10n.filter_max_days,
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
        const SizedBox(height: 6),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.filter_without_offers),
          value: _withoutOffers,
          onChanged: (value) => setState(() => _withoutOffers = value),
        ),
      ],
    );
  }
}
