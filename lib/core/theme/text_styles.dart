import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:taskflow/core/theme/app_colors.dart';

class TextStyles {

  static const TextStyle primaryTitle = TextStyle(fontSize: 32, fontWeight: FontWeight(600));
  static const TextStyle principalText = TextStyle(fontSize: 24, fontWeight: FontWeight(800));
  static const TextStyle sectionTitle = TextStyle(fontSize: 20, fontWeight: FontWeight(600));
  static const TextStyle subtitle = TextStyle(fontSize: 18, fontWeight: FontWeight(500));
  static const TextStyle bodyText = TextStyle(fontSize: 16, fontWeight: FontWeight(400));
  static const TextStyle detailText = TextStyle(fontSize: 14, fontWeight: FontWeight(400));
  static const TextStyle secondaryText = TextStyle(fontSize: 12, fontWeight: FontWeight(400));
  static const TextStyle button = TextStyle(fontSize: 14, fontWeight: FontWeight(600));

  //home progress 
  static const TextStyle sectionTitleProgress = TextStyle(fontSize: 20, fontWeight: FontWeight(600), color: AppColors.fontHomeProgress);


}