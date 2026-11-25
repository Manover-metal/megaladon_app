import 'package:megaladon/generated/l10n/app_localizations.dart';

/// Сортировка лент торговой площадки: объявления и услуги.
enum MarketIndexSort {
  newest('new'),
  oldest('old'),
  priceAsc('price_asc'),
  priceDesc('price_desc');

  const MarketIndexSort(this.apiName);
  final String apiName;

  String localize(AppLocalizations l10n) {
    switch (this) {
      case MarketIndexSort.newest:
        return l10n.sort_newest;
      case MarketIndexSort.oldest:
        return l10n.sort_oldest;
      case MarketIndexSort.priceAsc:
        return l10n.sort_cheap;
      case MarketIndexSort.priceDesc:
        return l10n.sort_expensive;
    }
  }
}
