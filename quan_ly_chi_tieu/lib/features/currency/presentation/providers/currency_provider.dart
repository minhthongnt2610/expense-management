import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/services/exchange_rate_service.dart';

/// Supported currencies for the converter.
class CurrencyInfo {
  final String code;
  final String name;
  final String flag;

  const CurrencyInfo({
    required this.code,
    required this.name,
    required this.flag,
  });
}

/// All supported currencies for conversion.
const supportedCurrencies = [
  CurrencyInfo(code: 'VND', name: 'Việt Nam Đồng', flag: '🇻🇳'),
  CurrencyInfo(code: 'USD', name: 'US Dollar', flag: '🇺🇸'),
  CurrencyInfo(code: 'EUR', name: 'Euro', flag: '🇪🇺'),
  CurrencyInfo(code: 'GBP', name: 'British Pound', flag: '🇬🇧'),
  CurrencyInfo(code: 'JPY', name: 'Japanese Yen', flag: '🇯🇵'),
  CurrencyInfo(code: 'KRW', name: 'Korean Won', flag: '🇰🇷'),
  CurrencyInfo(code: 'CNY', name: 'Chinese Yuan', flag: '🇨🇳'),
  CurrencyInfo(code: 'THB', name: 'Thai Baht', flag: '🇹🇭'),
  CurrencyInfo(code: 'SGD', name: 'Singapore Dollar', flag: '🇸🇬'),
  CurrencyInfo(code: 'AUD', name: 'Australian Dollar', flag: '🇦🇺'),
  CurrencyInfo(code: 'CAD', name: 'Canadian Dollar', flag: '🇨🇦'),
  CurrencyInfo(code: 'CHF', name: 'Swiss Franc', flag: '🇨🇭'),
  CurrencyInfo(code: 'INR', name: 'Indian Rupee', flag: '🇮🇳'),
  CurrencyInfo(code: 'MYR', name: 'Malaysian Ringgit', flag: '🇲🇾'),
  CurrencyInfo(code: 'TWD', name: 'Taiwan Dollar', flag: '🇹🇼'),
  CurrencyInfo(code: 'HKD', name: 'Hong Kong Dollar', flag: '🇭🇰'),
];

// ─── State ───────────────────────────────────────────────────────

class CurrencyConverterState {
  final String fromCurrency;
  final String toCurrency;
  final String amount;
  final double? convertedAmount;
  final bool isConverting;
  final String? error;

  const CurrencyConverterState({
    this.fromCurrency = 'VND',
    this.toCurrency = 'USD',
    this.amount = '',
    this.convertedAmount,
    this.isConverting = false,
    this.error,
  });

  CurrencyConverterState copyWith({
    String? fromCurrency,
    String? toCurrency,
    String? amount,
    double? convertedAmount,
    bool? isConverting,
    String? error,
    bool clearConverted = false,
  }) {
    return CurrencyConverterState(
      fromCurrency: fromCurrency ?? this.fromCurrency,
      toCurrency: toCurrency ?? this.toCurrency,
      amount: amount ?? this.amount,
      convertedAmount: clearConverted ? null : (convertedAmount ?? this.convertedAmount),
      isConverting: isConverting ?? this.isConverting,
      error: error,
    );
  }

  double get amountValue => double.tryParse(amount) ?? 0;
}

// ─── State Notifier ──────────────────────────────────────────────

class CurrencyConverterNotifier extends StateNotifier<CurrencyConverterState> {
  final ExchangeRateService _service;

  CurrencyConverterNotifier(this._service)
      : super(const CurrencyConverterState());

  void updateAmount(String amount) {
    state = state.copyWith(amount: amount, clearConverted: true);
  }

  void setFromCurrency(String code) {
    state = state.copyWith(fromCurrency: code, clearConverted: true);
  }

  void setToCurrency(String code) {
    state = state.copyWith(toCurrency: code, clearConverted: true);
  }

  /// Swap from and to currencies.
  void swapCurrencies() {
    state = state.copyWith(
      fromCurrency: state.toCurrency,
      toCurrency: state.fromCurrency,
      clearConverted: true,
    );
  }

  /// Perform the conversion using real-time API rates.
  Future<void> convert() async {
    if (state.amountValue <= 0) {
      state = state.copyWith(error: 'Vui lòng nhập số tiền');
      return;
    }

    state = state.copyWith(isConverting: true, error: null);

    try {
      final result = await _service.convertCurrency(
        amount: state.amountValue,
        from: state.fromCurrency,
        to: state.toCurrency,
      );

      state = state.copyWith(
        isConverting: false,
        convertedAmount: result,
      );
    } catch (e) {
      state = state.copyWith(
        isConverting: false,
        error: 'Không thể chuyển đổi: ${e.toString()}',
      );
    }
  }
}

final currencyConverterProvider =
    StateNotifierProvider.autoDispose<CurrencyConverterNotifier, CurrencyConverterState>(
  (ref) => CurrencyConverterNotifier(ref.read(exchangeRateServiceProvider)),
);
