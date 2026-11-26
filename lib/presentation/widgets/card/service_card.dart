import 'package:megaladon/data/models/dictionary/moderation_status.dart';
import 'package:auto_route/auto_route.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:megaladon/data/models/service_model.dart';
import 'package:megaladon/generated/l10n/app_localizations.dart';
import 'package:megaladon/presentation/routing/router.dart';
import 'package:megaladon/presentation/widgets/card/moderation_status_chip.dart';

/// Услуга в ленте маркетплейса: фотография квадратом
/// слева, без фото текст занимает всю ширину.
class ServiceCard extends StatelessWidget {
  const ServiceCard(
      {required this.service, this.showStatus = false, super.key});
  final ServiceModel service;

  /// В «Моих объявлениях» показываем статус модерации; в общей ленте он
  /// всегда «активно» и чип только шумит.
  final bool showStatus;

  static const double _thumb = 92;

  Null Function() _onTap(BuildContext context) => () {
        context.router.push(DetailsServiceRoute(id: service.id));
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context)!;

    // У услуги цена — стартовая: работа считается по объёму. Цена
    // необязательна, и без неё строка не рисуется вовсе.
    final amount = service.priceFormatted;
    final price = amount == null ? null : l10n.priceFromAmount(amount);

    // Услуги почти всегда публикуют без фотографии. Заглушка-квадрат в такой
    // ленте превращается в колонку одинаковых серых плашек, поэтому позиция
    // без фото просто отдаёт текстовому блоку всю ширину.
    final media = service.media.where((file) => file.active).toList();

    final meta = [
      if (service.city != null) service.city!.name,
      if (service.createdAt != null) service.createdAt!,
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Material(
        color: scheme.tertiary,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: _onTap(context),
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: scheme.onTertiary),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (media.isNotEmpty) ...[
                  _ServiceThumb(url: media.first.url, size: _thumb),
                  const SizedBox(width: 11),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (showStatus &&
                          service.status != ModerationStatus.active) ...[
                        ModerationStatusChip(status: service.status),
                        const SizedBox(height: 6),
                      ],
                      Text(
                        service.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.3,
                          fontWeight: FontWeight.w600,
                          color: theme.textTheme.bodyMedium?.color,
                        ),
                      ),
                      if (price != null) ...[
                        const SizedBox(height: 5),
                        Text(
                          price,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                          ),
                        ),
                      ],
                      if (service.categories.isNotEmpty) ...[
                        const SizedBox(height: 5),
                        // Несколько категорий — одной строкой, лишнее в многоточие.
                        Text(
                          service.categoryNames,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: scheme.secondary,
                          ),
                        ),
                      ],
                      if (meta.isNotEmpty) ...[
                        const SizedBox(height: 5),
                        // Wrap, а не Row: длинное название категории вместе
                        // с городом в 92 px оставшейся ширины не влезает.
                        Wrap(
                          spacing: 9,
                          runSpacing: 2,
                          children: meta
                              .map((item) => Text(
                                    item,
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: scheme.secondary,
                                    ),
                                  ))
                              .toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Первая фотография позиции.
class _ServiceThumb extends StatelessWidget {
  const _ServiceThumb({required this.url, required this.size});
  final String url;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: size,
        height: size,
        color: scheme.secondaryContainer,
        child: CachedNetworkImage(
          imageUrl: url,
          fit: BoxFit.cover,
          progressIndicatorBuilder: (_, __, ___) =>
              Icon(Icons.image_outlined, color: scheme.secondary),
          errorWidget: (_, __, ___) =>
              Icon(Icons.broken_image_outlined, color: scheme.secondary),
        ),
      ),
    );
  }
}
