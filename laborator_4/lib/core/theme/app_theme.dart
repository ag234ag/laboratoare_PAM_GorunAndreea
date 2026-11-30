import 'package:flutter/material.dart';

import 'package:fashion_store/core/theme/app_colors.dart';
import 'package:fashion_store/core/theme/app_text_styles.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    fontFamily: AppTextStyles.family,
    scaffoldBackgroundColor: AppColors.white,
  );
}
