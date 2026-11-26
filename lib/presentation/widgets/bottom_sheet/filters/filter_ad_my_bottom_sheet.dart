import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/advert/my/advert_screen_my_cubit.dart';
import 'package:megaladon/logic/screens/service/my/service_screen_my_cubit.dart';
import 'package:megaladon/data/models/request/index_period_enum.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';
import 'package:megaladon/presentation/widgets/form/field/number_field.dart';

class FilterMyAdBottomSheet extends StatefulWidget {
  const FilterMyAdBottomSheet({super.key});

  @override
  State<FilterMyAdBottomSheet> createState() => _FilterMyAdBottomSheetState();
}

class _FilterMyAdBottomSheetState extends State<FilterMyAdBottomSheet> {
  late TextEditingController _fromController;
  late TextEditingController _beforeController;
  late IndexPeriod _period;

  void _back() {
    final from = int.tryParse(_fromController.value.text);
    final before = int.tryParse(_beforeController.value.text);
    final adverts = context.read<AdvertScreenMyCubit>();
    adverts.changeParams(adverts.state.params.copyWith(
      startRow: 0,
      priceMin: from,
      priceMax: before,
      last: _period,
    ));
    final services = context.read<ServiceScreenMyCubit>();
    services.changeParams(services.state.params.copyWith(
      startRow: 0,
      priceMin: from,
      priceMax: before,
      last: _period,
    ));
    context.router.pop(true);
  }

  void _reset() {
    _fromController.clear();
    _beforeController.clear();
    setState(() => _period = IndexPeriod.allTime);
  }

  @override
  void initState() {
    final params = context.read<AdvertScreenMyCubit>().state.params;
    _fromController =
        TextEditingController(text: params.priceMin?.toString() ?? '');
    _beforeController =
        TextEditingController(text: params.priceMax?.toString() ?? '');
    _period = params.last;
    super.initState();
  }

  @override
  void dispose() {
    _fromController.dispose();
    _beforeController.dispose();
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
      ],
    );
  }
}
