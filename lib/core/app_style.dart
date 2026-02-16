import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static const TextStyle white16Medium = TextStyle(
    color: AppColors.white,
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );
  static const TextStyle black16Medium = TextStyle(
    color: AppColors.black,
    fontWeight: FontWeight.w500,
    fontSize: 16,
  );
  static const TextStyle gray12Medium = TextStyle(
    color: AppColors.gray,
    fontWeight: FontWeight.w500,
    fontSize: 12,
  );

}
