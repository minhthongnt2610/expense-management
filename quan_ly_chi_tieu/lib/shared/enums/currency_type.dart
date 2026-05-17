/// Supported currencies with conversion rate.
/// Extended to support multiple international currencies.
enum CurrencyType {
  vnd,
  usd,
  eur,
  gbp,
  jpy,
  krw,
  cny,
  thb,
  sgd;

  String get symbol => switch (this) {
        CurrencyType.vnd => 'đ',
        CurrencyType.usd => '\$',
        CurrencyType.eur => '€',
        CurrencyType.gbp => '£',
        CurrencyType.jpy => '¥',
        CurrencyType.krw => '₩',
        CurrencyType.cny => '¥',
        CurrencyType.thb => '฿',
        CurrencyType.sgd => 'S\$',
      };

  String get code => switch (this) {
        CurrencyType.vnd => 'VND',
        CurrencyType.usd => 'USD',
        CurrencyType.eur => 'EUR',
        CurrencyType.gbp => 'GBP',
        CurrencyType.jpy => 'JPY',
        CurrencyType.krw => 'KRW',
        CurrencyType.cny => 'CNY',
        CurrencyType.thb => 'THB',
        CurrencyType.sgd => 'SGD',
      };

  String get displayName => switch (this) {
        CurrencyType.vnd => 'Việt Nam Đồng',
        CurrencyType.usd => 'US Dollar',
        CurrencyType.eur => 'Euro',
        CurrencyType.gbp => 'British Pound',
        CurrencyType.jpy => 'Japanese Yen',
        CurrencyType.krw => 'Korean Won',
        CurrencyType.cny => 'Chinese Yuan',
        CurrencyType.thb => 'Thai Baht',
        CurrencyType.sgd => 'Singapore Dollar',
      };

  String get flag => switch (this) {
        CurrencyType.vnd => '🇻🇳',
        CurrencyType.usd => '🇺🇸',
        CurrencyType.eur => '🇪🇺',
        CurrencyType.gbp => '🇬🇧',
        CurrencyType.jpy => '🇯🇵',
        CurrencyType.krw => '🇰🇷',
        CurrencyType.cny => '🇨🇳',
        CurrencyType.thb => '🇹🇭',
        CurrencyType.sgd => '🇸🇬',
      };

  /// Approximate conversion rate: 1 USD ≈ 24,500 VND
  static const double usdToVndRate = 24500.0;

  /// Convert amount between currencies (uses hardcoded fallback rate for VND ↔ USD).
  double convert(double amount, CurrencyType target) {
    if (this == target) return amount;
    if (this == CurrencyType.vnd && target == CurrencyType.usd) {
      return amount / usdToVndRate;
    }
    if (this == CurrencyType.usd && target == CurrencyType.vnd) {
      return amount * usdToVndRate;
    }
    return amount; // For other pairs, use the exchange rate API
  }
}
