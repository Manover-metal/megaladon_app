import 'package:flutter/material.dart';
import 'package:megaladon/presentation/widgets/buttons/elevated_button.dart';
import 'package:megaladon/presentation/widgets/form/field_style.dart';

/// Каркас шторки: ручка, заголовок со «Сбросить» справа, прокручиваемое
/// тело и кнопка «Применить», прижатая к низу. Шторка не выше 88 % экрана,
/// кнопка не уезжает под клавиатуру. Поля внутри — в нейтральном оформлении
/// [FieldStyle], чтобы семь янтарных рамок подряд не превращались в решётку.
///
/// Сброс и кнопка необязательны: меню «Создать» — тот же каркас без них.
class FilterSheetScaffold extends StatelessWidget {
  const FilterSheetScaffold({
    required this.title,
    required this.children,
    super.key,
    this.resetLabel,
    this.applyLabel,
    this.onReset,
    this.onApply,
  });
  final String title;
  final String? resetLabel;
  final String? applyLabel;
  final VoidCallback? onReset;
  final VoidCallback? onApply;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.88;

    // Material, а не Container с цветом: SheetTile — это ListTile, он рисует
    // подложку и ripple на ближайшем Material; цветной контейнер поверх
    // прятал их (Flutter об этом предупреждает в debug).
    return Material(
      color: scheme.surface,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      clipBehavior: Clip.antiAlias,
      child: Container(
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
              padding: EdgeInsets.fromLTRB(20, 10, onReset == null ? 20 : 8, 2),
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
                  if (onReset != null)
                    TextButton(
                      onPressed: onReset,
                      child: Text(
                        resetLabel!,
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
            if (onApply != null)
              Container(
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: scheme.onTertiary)),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                    child: ElevatedButtonApp(
                        text: applyLabel!, onPressed: onApply!),
                  ),
                ),
              )
            else
              const SafeArea(top: false, child: SizedBox(height: 8)),
          ],
        ),
      ),
    );
  }
}

/// Подпись секции в шторке — та же [FieldLabel], что над полями; отступы
/// повторяют поле: 5 от предыдущего (у него свои 5 снизу), 5 до рамки.
class FilterSectionLabel extends StatelessWidget {
  const FilterSectionLabel(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 10, bottom: 5),
        child: FieldLabel(text),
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

/// Один из способов показать шторку на этом каркасе: без собственного фона и
/// тени, чтобы скруглённый верх каркаса был виден.
Future<T?> showSheet<T>(BuildContext context, Widget sheet) =>
    showModalBottomSheet<T>(
      context: context,
      useRootNavigator: true,
      useSafeArea: true,
      isScrollControlled: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      builder: (_) => sheet,
    );

/// Строка меню в шторке: иконка в квадрате, название, шеврон. Меню
/// «Создать», «Пожаловаться / Заблокировать».
class SheetTile extends StatelessWidget {
  const SheetTile({
    required this.icon,
    required this.title,
    required this.onTap,
    super.key,
    this.color,
  });
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  /// Цвет иконки и названия; по умолчанию янтарная иконка и обычный текст.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: scheme.tertiary,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: scheme.onTertiary),
        ),
        alignment: Alignment.center,
        child: Icon(icon, color: color ?? scheme.primary),
      ),
      title: Text(title, style: color == null ? null : TextStyle(color: color)),
      trailing: Icon(Icons.chevron_right, color: scheme.secondary),
      onTap: onTap,
    );
  }
}
