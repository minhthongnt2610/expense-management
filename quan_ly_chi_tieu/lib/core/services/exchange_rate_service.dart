import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

/// Exchange rate data model from API response.
class ExchangeRateData {
  final String baseCode;
  final Map<String, double> conversionRates;
  final DateTime lastUpdated;

  const ExchangeRateData({
    required this.baseCode,
    required this.conversionRates,
    required this.lastUpdated,
  });

  /// Get rate for converting from base to target currency.
  double? getRate(String targetCode) => conversionRates[targetCode];

  /// Convert amount from base currency to target currency.
  double convert(double amount, String targetCode) {
    final rate = getRate(targetCode);
    if (rate == null) return 0;
    return amount * rate;
  }

  factory ExchangeRateData.fromJson(Map<String, dynamic> json) {
    final rates = (json['conversion_rates'] as Map<String, dynamic>)
        .map((key, value) => MapEntry(key, (value as num).toDouble()));

    return ExchangeRateData(
      baseCode: json['base_code'] as String,
      conversionRates: rates,
      lastUpdated: DateTime.fromMillisecondsSinceEpoch(
        (json['time_last_update_unix'] as int) * 1000,
      ),
    );
  }
}

/// Service for fetching exchange rates from ExchangeRate-API.
class ExchangeRateService {
  static const String _apiKey = 'e5b45859bb5fe71933be535b';
  static const String _baseUrl = 'https://v6.exchangerate-api.com/v6';

  /// Cached data to avoid excessive API calls.
  ExchangeRateData? _cachedData;
  DateTime? _cacheTime;

  /// Fetch latest rates with VND as base currency.
  /// Returns cached data if less than 1 hour old.
  Future<ExchangeRateData> getLatestRates({String base = 'VND'}) async {
    // Return cache if valid (less than 1 hour old)
    if (_cachedData != null &&
        _cacheTime != null &&
        DateTime.now().difference(_cacheTime!).inHours < 1) {
      return _cachedData!;
    }

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/$_apiKey/latest/$base'),
      );

      if (response.statusCode != 200) {
        throw Exception('Không thể lấy tỷ giá (${response.statusCode})');
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (json['result'] != 'success') {
        throw Exception('API trả về lỗi: ${json['error-type'] ?? 'unknown'}');
      }

      _cachedData = ExchangeRateData.fromJson(json);
      _cacheTime = DateTime.now();

      return _cachedData!;
    } catch (e) {
      // If we have cached data, return it even if expired
      if (_cachedData != null) return _cachedData!;
      rethrow;
    }
  }

  /// Convert amount between two currencies.
  /// Uses VND as base, so we convert: source → VND → target
  Future<double> convertCurrency({
    required double amount,
    required String from,
    required String to,
  }) async {
    if (from == to) return amount;

    final rates = await getLatestRates();

    if (from == 'VND') {
      // Direct conversion from VND
      return rates.convert(amount, to);
    } else if (to == 'VND') {
      // Convert to VND: divide by rate
      final rate = rates.getRate(from);
      if (rate == null || rate == 0) return 0;
      return amount / rate;
    } else {
      // Cross conversion: from → VND → to
      final fromRate = rates.getRate(from);
      final toRate = rates.getRate(to);
      if (fromRate == null || toRate == null || fromRate == 0) return 0;
      final amountInVND = amount / fromRate;
      return amountInVND * toRate;
    }
  }
}

// ─── Riverpod Providers ────────────────────────────────────────────

/// Singleton exchange rate service.
final exchangeRateServiceProvider = Provider<ExchangeRateService>(
  (ref) => ExchangeRateService(),
);

/// Fetch latest exchange rates (auto-cached).
final exchangeRateProvider = FutureProvider<ExchangeRateData>((ref) async {
  final service = ref.read(exchangeRateServiceProvider);
  return service.getLatestRates();
});
