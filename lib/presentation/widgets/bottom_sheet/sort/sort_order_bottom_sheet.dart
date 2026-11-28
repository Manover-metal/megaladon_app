import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:megaladon/data/models/request/order_index_sort_enum.dart';
import 'package:megaladon/data/models/request/params/index/order_index_request_params.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/logic/screens/orders/main/order_screen_main_cubit.dart';
import 'package:megaladon/presentation/widgets/bottom_sheet/filters/filter_sheet_scaffold.dart';

class SortOrderBottomSheet extends StatefulWidget {
  const SortOrderBottomSheet({super.key});

  Future<bool?> show(BuildContext context) => showSheet<bool>(context, this);

  @override
  State<SortOrderBottomSheet> createState() => _SortOrderBottomSheetState();
}

class _SortOrderBottomSheetState extends State<SortOrderBottomSheet> {
  static const _defaults = OrderIndexRequestParams();

  late OrderIndexSort _sort;
  late bool _desc;

  void _back() {
    final cubit = context.read<OrderScreenMainCubit>();
    cubit.changeParams(
        cubit.state.params.copyWith(startRow: 0, sort: _sort, desc: _desc));
    context.router.pop(true);
  }

  void _reset() => setState(() {
        _sort = _defaults.sort;
        _desc = _defaults.desc;
      });

  @override
  void initState() {
    final params = context.read<OrderScreenMainCubit>().state.params;
    _sort = params.sort;
    _desc = params.desc;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return FilterSheetScaffold(
      title: l10n.sort,
      resetLabel: l10n.filter_reset,
      applyLabel: l10n.apply,
      onReset: _reset,
      onApply: _back,
      children: [
        FilterSectionLabel(l10n.sort),
        FilterChoiceChips<OrderIndexSort>(
          values: OrderIndexSort.values,
          selected: _sort,
          label: (s) => s.localize(l10n),
          onSelected: (s) => setState(() => _sort = s),
        ),
        FilterSectionLabel(l10n.sort_direction),
        FilterChoiceChips<bool>(
          values: const [true, false],
          selected: _desc,
          label: (desc) => desc ? l10n.sort_desc : l10n.sort_asc,
          onSelected: (desc) => setState(() => _desc = desc),
        ),
      ],
    );
  }
}
