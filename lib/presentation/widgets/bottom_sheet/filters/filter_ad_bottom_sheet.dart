import 'package:megaladon/data/models/request/market_index_sort.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/request/index_period_enum.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/advert/main/advert_screen_main_cubit.dart';
import 'package:megaladon/logic/screens/service/main/service_screen_main_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/field/number_field.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/category_picker.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';

class FilterAdBottomSheet extends StatefulWidget {
  const FilterAdBottomSheet({required this.kind, super.key});

  /// Дерево категорий открытой вкладки; категория применяется только к ней.
  final CategoryKind kind;

  @override
  State<FilterAdBottomSheet> createState() => _FilterAdBottomSheetState();
}

class _FilterAdBottomSheetState extends State<FilterAdBottomSheet> {
  late TextEditingController _queryController;
  late TextEditingController _fromController;
  late TextEditingController _beforeController;
  late IndexPeriod _period;
  late CategoryPickerController _categoryController;
  late CityPickerController _cityController;
  late bool _withPhoto;
  late MarketIndexSort _sort;

  void _back() {
    final adverts = context.read<AdvertScreenMainCubit>();
    final services = context.read<ServiceScreenMainCubit>();
    final isService = widget.kind == CategoryKind.service;
    final query = _queryController.text;
    final city = _cityController.value;
    final priceMin = int.tryParse(_fromController.text);
    final priceMax = int.tryParse(_beforeController.text);
    final last = _period;
    // Объявления и услуги фильтруются одной шторкой. Категория — из дерева
    // открытой вкладки, у другой ленты остаётся своя.
    adverts.changeParams(adverts.state.params.withFilters(
      query: query,
      category:
          isService ? adverts.state.params.category : _categoryController.value,
      city: city,
      priceMin: priceMin,
      priceMax: priceMax,
      last: last,
      withPhoto: _withPhoto,
      sort: _sort,
    ));
    services.changeParams(services.state.params.withFilters(
      query: query,
      category: isService
          ? _categoryController.value
          : services.state.params.category,
      city: city,
      priceMin: priceMin,
      priceMax: priceMax,
      last: last,
      withPhoto: _withPhoto,
      sort: _sort,
    ));

    context.router.pop(true);
  }

  void _reset() {
    _queryController.clear();
    _fromController.clear();
    _beforeController.clear();
    _categoryController.value = null;
    _cityController.value = null;
    setState(() {
      _period = IndexPeriod.allTime;
      _withPhoto = false;
      _sort = MarketIndexSort.newest;
    });
  }

  @override
  void initState() {
    final params = context.read<AdvertScreenMainCubit>().state.params;
    _queryController = TextEditingController(text: params.query ?? '');
    _fromController =
        TextEditingController(text: params.priceMin?.toString() ?? '');
    _beforeController =
        TextEditingController(text: params.priceMax?.toString() ?? '');
    _period = params.last;
    _categoryController = CategoryPickerController(
        category: widget.kind == CategoryKind.service
            ? context.read<ServiceScreenMainCubit>().state.params.category
            : params.category);
    _cityController = CityPickerController(city: params.city);
    _withPhoto = params.withPhoto;
    _sort = params.sort;
    super.initState();
  }

  @override
  void dispose() {
    _queryController.dispose();
    _fromController.dispose();
    _beforeController.dispose();
    _categoryController.dispose();
    _cityController.dispose();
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
          kind: widget.kind,
          label: l10n.category,
          controller: _categoryController,
          withNull: true,
        ),
        CityPicker(
          label: l10n.city,
          controller: _cityController,
          withNull: true,
        ),
        FilterSectionLabel(l10n.priceTenge),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child:
                  NumberFieldApp(controller: _fromController, label: l10n.from),
            ),
            const SizedBox(width: 12),
            Expanded(
              child:
                  NumberFieldApp(controller: _beforeController, label: l10n.to),
            ),
          ],
        ),
        FilterSectionLabel(l10n.last_period),
        FilterChoiceChips<IndexPeriod>(
          values: IndexPeriod.values,
          selected: _period,
          label: (p) => p.localize(l10n),
          onSelected: (p) => setState(() => _period = p),
        ),
        FilterSectionLabel(l10n.sort),
        FilterChoiceChips<MarketIndexSort>(
          values: MarketIndexSort.values,
          selected: _sort,
          label: (s) => s.localize(l10n),
          onSelected: (s) => setState(() => _sort = s),
        ),
        const SizedBox(height: 6),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.filter_with_photo),
          value: _withPhoto,
          onChanged: (value) => setState(() => _withPhoto = value),
        ),
      ],
    );
  }
}
