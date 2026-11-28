import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/request/params/index/store_index_request_params.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/store/main/store_screen_main_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/field/text_field.dart';
import 'package:megaladon/presentation/widgets/form/picker/dictionary/city_picker.dart';

class FilterStoreBottomSheet extends StatefulWidget {
  const FilterStoreBottomSheet({super.key});

  @override
  State<FilterStoreBottomSheet> createState() => _FilterStoreBottomSheetState();
}

class _FilterStoreBottomSheetState extends State<FilterStoreBottomSheet> {
  static const _ratingOptions = [null, 3, 4, 5];

  late CityPickerController _cityController;
  late TextEditingController _nameController;
  late int? _ratingMin;
  late StoreIndexSort _sort;

  void _back() {
    final cubit = context.read<StoreScreenMainCubit>();
    cubit.changeParams(cubit.state.params.withFilters(
      city: _cityController.value,
      name: _nameController.text,
      ratingMin: _ratingMin,
      sort: _sort,
    ));
    context.router.pop(true);
  }

  void _reset() {
    _nameController.clear();
    _cityController.value = null;
    setState(() {
      _ratingMin = null;
      _sort = StoreIndexSort.newest;
    });
  }

  @override
  void initState() {
    final params = context.read<StoreScreenMainCubit>().state.params;
    _cityController = CityPickerController(city: params.city);
    _nameController = TextEditingController(text: params.name ?? '');
    _ratingMin = params.ratingMin;
    _sort = params.sort;
    super.initState();
  }

  @override
  void dispose() {
    _cityController.dispose();
    _nameController.dispose();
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
          controller: _nameController,
          hintText: l10n.filter_store_name,
        ),
        CityPicker(
          label: l10n.city,
          controller: _cityController,
          withNull: true,
        ),
        FilterSectionLabel(l10n.filter_rating_min),
        FilterChoiceChips<int?>(
          values: _ratingOptions,
          selected: _ratingMin,
          label: (r) => r == null ? l10n.all : '$r ★',
          onSelected: (r) => setState(() => _ratingMin = r),
        ),
        FilterSectionLabel(l10n.sort),
        FilterChoiceChips<StoreIndexSort>(
          values: StoreIndexSort.values,
          selected: _sort,
          label: (s) => s.localize(l10n),
          onSelected: (s) => setState(() => _sort = s),
        ),
      ],
    );
  }
}
