import 'package:flutter/material.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../../../Core/utils/app_text_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const SectionHeader({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppTextStyles.mobileHeadingsH4),
        GestureDetector(
          onTap: onTap,
          child: Row(
            children: [
              Text(
                "عرض المزيد",
                style: AppTextStyles.mobileButtonsSmall
                    .copyWith(color: Theme.of(context).colorScheme.primary),
              ),
              Icon(
                SolarIconsOutline.altArrowLeft,
                size: 20,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
