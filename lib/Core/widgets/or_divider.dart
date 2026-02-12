import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.8),
              thickness: 1,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              S.of(context).or,
              style: AppTextStyles.mobileCaptionOverlineCaption.copyWith(
                color: Theme.of(context).hintColor.withValues(alpha: 0.6),
              ),
            ),
          ),
          Expanded(
            child: Divider(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.8),
              thickness: 1,
            ),
          ),
        ],
      ),
    );
  }
}
