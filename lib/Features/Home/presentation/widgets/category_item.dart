import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/utils/app_colors.dart';
import '../../../../Core/utils/app_router.dart';
import '../../../../Core/utils/app_text_styles.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  const CategoryItem({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            //context.push(AppRouter.kSubSection, extra: title);
          },
          child: Container(
            height: 90.h,
            width: 90.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.babyBlueColor,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(
                color: theme.colorScheme.secondary,
                width: 1.w,
              ),
              boxShadow: [
                BoxShadow(
                  blurRadius: 4,
                  spreadRadius: 0,
                  offset: const Offset(0, 1),
                  color: const Color(0xff212121).withOpacity(.25),
                ),
              ],
            ),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.mobileHeadingsH4.copyWith(fontSize: 18.sp),
            ),
          ),
        ),
        SizedBox(height: 12.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppTextStyles.mobileCaptionOverlineOverline,
        ),
      ],
    );
  }
}
