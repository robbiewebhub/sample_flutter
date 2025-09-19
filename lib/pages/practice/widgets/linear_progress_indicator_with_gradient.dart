import 'package:flutter/material.dart';
import 'package:voca_voca/core/theme/app_colors.dart';
import 'package:voca_voca/core/theme/app_size.dart';

class LinearProgressIndicatorWithGradient extends StatelessWidget {
  const LinearProgressIndicatorWithGradient({
    required this.percentage,
    super.key,
  });
  final double percentage;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.radiusMultiplier),
      child: SizedBox(
        height: 6.heightMultiplier,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                height: 3.heightMultiplier,
                decoration: BoxDecoration(
                  color: AppColors.borderColor,
                  borderRadius: BorderRadius.circular(20.radiusMultiplier),
                ),
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                return Container(
                  width: constraints.maxWidth * percentage,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20.radiusMultiplier),
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary3,
                        AppColors.primary3.withValues(alpha: 0.5),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
