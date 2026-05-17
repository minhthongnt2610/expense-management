import 'package:intl/intl.dart';

/// Extensions on [num] for currency formatting.
extension NumberExtensions on num {
  /// Format as VND: 25.000.000
  String toVND() {
    final formatter = NumberFormat('#,###', 'vi_VN');
    return formatter.format(this);
  }

  /// Format as VND with suffix: 25.000.000đ
  String toVNDWithSymbol() {
    return '${toVND()}đ';
  }

  /// Format as USD: \$1,280.00
  String toUSD() {
    final formatter = NumberFormat.currency(locale: 'en_US', symbol: '\$');
    return formatter.format(this);
  }

  /// Format as compact: 12.5tr, 4.2tr
  String toCompactVND() {
    if (this >= 1000000000) {
      return '${(this / 1000000000).toStringAsFixed(1)}tỷ';
    } else if (this >= 1000000) {
      return '${(this / 1000000).toStringAsFixed(1)}tr';
    } else if (this >= 1000) {
      return '${(this / 1000).toStringAsFixed(0)}k';
    }
    return toStringAsFixed(0);
  }

  /// Format as percentage: 75%
  String toPercent() => '${toStringAsFixed(0)}%';
}
