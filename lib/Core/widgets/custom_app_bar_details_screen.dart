import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:solar_icons/solar_icons.dart';
import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';

class CustomAppBarDetailsScreen extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150.h,
      width: double.infinity,
      color: Theme.of(context).colorScheme.primary,
      padding: EdgeInsets.only(
        right: 16.w,
        left: 16.w,
        top: 78.h,
        bottom: 16.h,
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Theme.of(
              context,
            ).colorScheme.secondary.withOpacity(.25),
            child: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(SolarIconsOutline.arrowRight),
            ),
          ),
          SizedBox(width: 36.w),
          Expanded(
            child: TextFormField(
              decoration: InputDecoration(
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
                hintText: "ابحث عن مستلزمات القهوة",
                hintStyle: AppTextStyles.mobilePlaceholdersSmall.copyWith(
                  color: AppColors.secondary,
                ),
                prefixIcon: Icon(Icons.search, color: AppColors.secondary),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 16.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(150.h);
}
