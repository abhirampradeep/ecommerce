import 'package:ecommerce/core/helper/themes/app_color_theme.dart';
import 'package:ecommerce/core/helper/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:shimmer_animation/shimmer_animation.dart';

class Shimmereffect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer(
      duration: const Duration(seconds: 3),
      interval: const Duration(seconds: 5),
      color: AppColor.grey,
      colorOpacity: 0.3,
      enabled: true,
  
      direction: const ShimmerDirection.fromLTRB(),
      child: Container(color: AppColor.greyLight),
    );
  }
}