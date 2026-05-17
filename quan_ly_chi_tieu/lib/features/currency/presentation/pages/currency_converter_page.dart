import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/services/exchange_rate_service.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/loading_widget.dart';
import '../providers/currency_provider.dart';

/// Currency converter page with real-time exchange rates from API.
class CurrencyConverterPage extends ConsumerWidget {
  const CurrencyConverterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(currencyConverterProvider);
    final notifier = ref.read(currencyConverterProvider.notifier);
    final ratesAsync = ref.watch(exchangeRateProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Đổi Ngoại Tệ'),
        backgroundColor: AppColors.background,
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppValues.spaceLG),
        children: [
          // ─── Last Update Info ─────────────────────────────
          ratesAsync.when(
            data: (data) => _LastUpdateBanner(lastUpdated: data.lastUpdated),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          const SizedBox(height: AppValues.spaceLG),

          // ─── From Currency Card ──────────────────────────
          _CurrencyInputCard(
            label: 'Từ',
            selectedCurrency: state.fromCurrency,
            amount: state.amount,
            onCurrencyChanged: notifier.setFromCurrency,
            onAmountChanged: notifier.updateAmount,
            isEditable: true,
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── Swap Button ─────────────────────────────────
          Center(
            child: GestureDetector(
              onTap: notifier.swapCurrencies,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.swap_vert_rounded,
                  color: AppColors.textPrimary,
                  size: AppValues.iconLG,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppValues.spaceMD),

          // ─── To Currency Card ────────────────────────────
          _CurrencyInputCard(
            label: 'Sang',
            selectedCurrency: state.toCurrency,
            amount: state.convertedAmount != null
                ? _formatResult(state.convertedAmount!, state.toCurrency)
                : '',
            onCurrencyChanged: notifier.setToCurrency,
            isEditable: false,
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Error ───────────────────────────────────────
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppValues.spaceMD),
              child: Text(
                state.error!,
                style: AppTextStyles.bodySmall.copyWith(color: AppColors.expense),
                textAlign: TextAlign.center,
              ),
            ),

          // ─── Convert Button ──────────────────────────────
          SizedBox(
            height: AppValues.buttonHeight,
            child: ElevatedButton(
              onPressed: state.isConverting ? null : () => notifier.convert(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.textPrimary,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppValues.radiusLG),
                ),
                elevation: 0,
              ),
              child: state.isConverting
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation(AppColors.textPrimary),
                      ),
                    )
                  : Text(
                      'Chuyển Đổi',
                      style: AppTextStyles.buttonText.copyWith(
                        color: AppColors.textPrimary,
                      ),
                    ),
            ),
          ),
          const SizedBox(height: AppValues.spaceXL),

          // ─── Result Card ─────────────────────────────────
          if (state.convertedAmount != null) _ConversionResultCard(state: state),

          const SizedBox(height: AppValues.spaceXL),

          // ─── Popular Rates ───────────────────────────────
          ratesAsync.when(
            data: (data) => _PopularRatesSection(data: data),
            loading: () => const LoadingWidget(message: 'Đang tải tỷ giá...'),
            error: (error, _) => Text(
              'Lỗi: $error',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.expense),
            ),
          ),

          const SizedBox(height: AppValues.spaceHuge),
        ],
      ),
    );
  }

  String _formatResult(double amount, String currency) {
    if (currency == 'VND') {
      return NumberFormat('#,###', 'vi_VN').format(amount);
    }
    return NumberFormat('#,##0.00', 'en_US').format(amount);
  }
}

// ─── Last Update Banner ──────────────────────────────────────────

class _LastUpdateBanner extends StatelessWidget {
  final DateTime lastUpdated;
  const _LastUpdateBanner({required this.lastUpdated});

  @override
  Widget build(BuildContext context) {
    final formatter = DateFormat('dd/MM/yyyy HH:mm');
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppValues.spaceMD,
        vertical: AppValues.spaceSM,
      ),
      decoration: BoxDecoration(
        color: AppColors.info.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppValues.radiusMD),
      ),
      child: Row(
        children: [
          Icon(Icons.update, size: AppValues.iconSM, color: AppColors.info),
          const SizedBox(width: AppValues.spaceSM),
          Expanded(
            child: Text(
              'Cập nhật lần cuối: ${formatter.format(lastUpdated)}',
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.info),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Currency Input Card ─────────────────────────────────────────

class _CurrencyInputCard extends StatelessWidget {
  final String label;
  final String selectedCurrency;
  final String amount;
  final ValueChanged<String>? onCurrencyChanged;
  final ValueChanged<String>? onAmountChanged;
  final bool isEditable;

  const _CurrencyInputCard({
    required this.label,
    required this.selectedCurrency,
    required this.amount,
    this.onCurrencyChanged,
    this.onAmountChanged,
    this.isEditable = true,
  });

  @override
  Widget build(BuildContext context) {
    final currencyInfo = supportedCurrencies.firstWhere(
      (c) => c.code == selectedCurrency,
      orElse: () => supportedCurrencies.first,
    );

    return Container(
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.bodySmall),
          const SizedBox(height: AppValues.spaceMD),
          Row(
            children: [
              // Currency Dropdown
              GestureDetector(
                onTap: () => _showCurrencyPicker(context),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppValues.spaceMD,
                    vertical: AppValues.spaceSM,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppValues.radiusMD),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(currencyInfo.flag, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: AppValues.spaceSM),
                      Text(
                        currencyInfo.code,
                        style: AppTextStyles.titleSmall.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: AppValues.spaceXS),
                      const Icon(
                        Icons.keyboard_arrow_down,
                        size: AppValues.iconMD,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppValues.spaceMD),
              // Amount Input
              Expanded(
                child: isEditable
                    ? TextField(
                        onChanged: onAmountChanged,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        textAlign: TextAlign.right,
                        style: AppTextStyles.headlineMedium,
                        decoration: InputDecoration(
                          hintText: '0',
                          hintStyle: AppTextStyles.headlineMedium.copyWith(
                            color: AppColors.textTertiary,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                        ),
                      )
                    : Text(
                        amount.isEmpty ? '0' : amount,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.headlineMedium.copyWith(
                          color: amount.isEmpty
                              ? AppColors.textTertiary
                              : AppColors.income,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showCurrencyPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppValues.radiusXXL),
        ),
      ),
      builder: (context) => _CurrencyPickerSheet(
        selectedCode: selectedCurrency,
        onSelected: (code) {
          onCurrencyChanged?.call(code);
          Navigator.pop(context);
        },
      ),
    );
  }
}

// ─── Currency Picker Bottom Sheet ────────────────────────────────

class _CurrencyPickerSheet extends StatelessWidget {
  final String selectedCode;
  final ValueChanged<String> onSelected;

  const _CurrencyPickerSheet({
    required this.selectedCode,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: AppValues.spaceLG),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppValues.spaceLG),
            child: Text('Chọn loại tiền', style: AppTextStyles.titleLarge),
          ),
          const SizedBox(height: AppValues.spaceMD),
          Expanded(
            child: ListView.builder(
              itemCount: supportedCurrencies.length,
              itemBuilder: (context, index) {
                final currency = supportedCurrencies[index];
                final isSelected = currency.code == selectedCode;
                return ListTile(
                  leading: Text(currency.flag, style: const TextStyle(fontSize: 24)),
                  title: Text(currency.code, style: AppTextStyles.titleSmall),
                  subtitle: Text(currency.name, style: AppTextStyles.bodySmall),
                  trailing: isSelected
                      ? const Icon(Icons.check_circle, color: AppColors.primary)
                      : null,
                  onTap: () => onSelected(currency.code),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Conversion Result Card ──────────────────────────────────────

class _ConversionResultCard extends StatelessWidget {
  final CurrencyConverterState state;

  const _ConversionResultCard({required this.state});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppValues.spaceLG),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary.withValues(alpha: 0.15),
            AppColors.primaryLight.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppValues.radiusXL),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.currency_exchange_rounded,
            color: AppColors.primaryDark,
            size: AppValues.iconXL,
          ),
          const SizedBox(height: AppValues.spaceMD),
          Text(
            '${_formatAmount(state.amountValue, state.fromCurrency)} ${state.fromCurrency}',
            style: AppTextStyles.titleMedium,
          ),
          const SizedBox(height: AppValues.spaceXS),
          const Icon(Icons.arrow_downward, color: AppColors.primaryDark),
          const SizedBox(height: AppValues.spaceXS),
          Text(
            '${_formatAmount(state.convertedAmount!, state.toCurrency)} ${state.toCurrency}',
            style: AppTextStyles.headlineMedium.copyWith(
              color: AppColors.income,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _formatAmount(double amount, String currency) {
    if (currency == 'VND') {
      return NumberFormat('#,###', 'vi_VN').format(amount);
    }
    if (amount >= 1) {
      return NumberFormat('#,##0.00', 'en_US').format(amount);
    }
    return NumberFormat('#,##0.000000', 'en_US').format(amount);
  }
}

// ─── Popular Rates Section ───────────────────────────────────────

class _PopularRatesSection extends StatelessWidget {
  final ExchangeRateData data;

  const _PopularRatesSection({required this.data});

  static const _popularCodes = ['USD', 'EUR', 'GBP', 'JPY', 'KRW', 'CNY', 'THB', 'SGD'];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Tỷ Giá Phổ Biến (→ VND)', style: AppTextStyles.titleLarge),
        const SizedBox(height: AppValues.spaceMD),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppValues.radiusXL),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            children: _popularCodes.map((code) {
              final rate = data.getRate(code);
              // Convert: 1 foreign = ? VND (invert rate since base is VND)
              final vndRate = (rate != null && rate > 0) ? (1.0 / rate) : null;
              final info = supportedCurrencies.firstWhere(
                (c) => c.code == code,
                orElse: () => CurrencyInfo(code: code, name: code, flag: '🏳️'),
              );
              return _RateRow(
                flag: info.flag,
                code: info.code,
                name: info.name,
                rate: vndRate,
                isLast: code == _popularCodes.last,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _RateRow extends StatelessWidget {
  final String flag;
  final String code;
  final String name;
  final double? rate;
  final bool isLast;

  const _RateRow({
    required this.flag,
    required this.code,
    required this.name,
    required this.rate,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppValues.spaceLG,
        vertical: AppValues.spaceMD,
      ),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: [
          Text(flag, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: AppValues.spaceMD),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(code, style: AppTextStyles.titleSmall),
                Text(name, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Text(
            rate != null ? _formatRate(rate!) : '—',
            style: AppTextStyles.titleSmall.copyWith(
              color: AppColors.income,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatRate(double rate) {
    if (rate >= 1) {
      return NumberFormat('#,##0.00', 'en_US').format(rate);
    }
    return NumberFormat('0.000000', 'en_US').format(rate);
  }
}
