import 'package:flutter/material.dart';

/// Centralized color palette for PennyPal.
/// Uses a finance-themed green palette with cream accents.
abstract final class AppColors {
  // ─── Primary Palette ───────────────────────────────────────────
  static const Color primary = Color(0xFFA8D84E);
  static const Color primaryDark = Color(0xFF7BAF2E);
  static const Color primaryLight = Color(0xFFD4F28E);
  static const Color primarySurface = Color(0xFFF0F7E0);

  // ─── Background ────────────────────────────────────────────────
  static const Color background = Color(0xFFF8F6F0);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF5F5F0);

  // ─── Text ──────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B6B6B);
  static const Color textTertiary = Color(0xFF9E9E9E);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Semantic ──────────────────────────────────────────────────
  static const Color income = Color(0xFF4CAF50);
  static const Color expense = Color(0xFFEF5350);
  static const Color warning = Color(0xFFFFA726);
  static const Color info = Color(0xFF42A5F5);

  // ─── Category Colors ───────────────────────────────────────────
  static const Color categoryFood = Color(0xFF4CAF50);
  static const Color categoryRent = Color(0xFF8D6E63);
  static const Color categoryFun = Color(0xFFAB47BC);
  static const Color categoryShopping = Color(0xFFFF7043);
  static const Color categoryHealth = Color(0xFFEF5350);
  static const Color categoryTransport = Color(0xFF42A5F5);
  static const Color categoryServices = Color(0xFF26A69A);
  static const Color categorySalary = Color(0xFF66BB6A);
  static const Color categoryOther = Color(0xFF78909C);

  // ─── UI Elements ───────────────────────────────────────────────
  static const Color border = Color(0xFFE0E0E0);
  static const Color divider = Color(0xFFF0F0F0);
  static const Color shadow = Color(0x1A000000);
  static const Color disabled = Color(0xFFBDBDBD);
  static const Color shimmer = Color(0xFFE0E0E0);

  // ─── Bottom Nav ────────────────────────────────────────────────
  static const Color navActive = Color(0xFF1A1A1A);
  static const Color navInactive = Color(0xFF9E9E9E);
  static const Color navBackground = Color(0xFFFFFFFF);

  // ─── Dark Accent (for balance card) ────────────────────────────
  static const Color darkCard = Color(0xFF2D2D2D);
  static const Color darkCardText = Color(0xFFFFFFFF);
}
