import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_values.dart';

/// App logo from [AppAssets.logo], used on auth screens and home header.
class AppLogo extends StatelessWidget {
  final double size;
  final double borderRadius;

  const AppLogo({
    super.key,
    this.size = 90,
    this.borderRadius = AppValues.radiusXL,
  });

  const AppLogo.small({super.key})
      : size = 40,
        borderRadius = AppValues.radiusSM;

  const AppLogo.large({super.key})
      : size = 90,
        borderRadius = AppValues.radiusXL;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Image.asset(
        AppAssets.logo,
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}
