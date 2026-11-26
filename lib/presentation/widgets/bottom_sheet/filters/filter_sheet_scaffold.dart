import 'package:flutter/material.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/form/field_style.dart';

/// Каркас шторки фильтров: ручка, заголовок со «Сбросить» справа,
/// прокручиваемое тело и кнопка «Применить», прижатая к низу. Шторка не
/// выше 88 % экрана, кнопка не уезжает под клавиатуру. Поля внутри —
/// в нейтральном оформлении [FieldStyle], чтобы семь янтарных рамок подряд
/// не превращались в решётку.
class FilterSheetScaffold extends StatelessWidget {
  const FilterSheetScaffold({
    required this.title,
    required this.resetLabel,
    required this.applyLabel,
    required this.onReset,
    required this.onApply,
    required this.children,
    super.key,
  });
  final String title;
  final String resetLabel;
  final String applyLabel;
  final VoidCallback onReset;
  final VoidCallback onApply;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Container(
        color: scheme.surface,
        constraints: BoxConstraints(maxHeight: maxHeight),
        padding:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 8),
            Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: scheme.onTertiary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 8, 2),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: theme.textTheme.bodyMedium?.color,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: onReset,
                    child: Text(
                      resetLabel,
                      style: TextStyle(fontSize: 14, color: scheme.secondary),
                    ),
                  ),
                ],
              ),
            ),
            Flexible(
              child: FieldStyle(
                neutral: true,
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                  children: children,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: scheme.onTertiary)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child:
                      ElevatedButtonApp(text: applyLabel, onPressed: onApply),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Подпись секции в шторке: маленькая серая, как заголовки разделов на
/// детальных экранах. Прежние 20 px янтарным спорили с полями.
class FilterSectionLabel extends StatelessWidget {
  const FilterSectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      );
}

/// Ряд чипов с одним выбранным значением: период, сортировка.
class FilterChoiceChips<T> extends StatelessWidget {
  const FilterChoiceChips({
    required this.values,
    required this.selected,
    required this.label,
    required this.onSelected,
    super.key,
  });
  final List<T> values;
  final T selected;
  final String Function(T value) label;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final value in values)
            ChoiceChip(
              label: Text(label(value)),
              selected: value == selected,
              showCheckmark: false,
              onSelected: (_) => onSelected(value),
            ),
        ],
      );
}
