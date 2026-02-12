import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_colors.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:solar_icons/solar_icons.dart';

class CustomAppBarHome extends StatelessWidget {
  const CustomAppBarHome({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: [
          Positioned(
            child: Image.asset(
              "assets/images/app_bar.png", // وضع الصورة كخلفية
              fit: BoxFit.cover, // جعل الصورة تغطي المساحة بالكامل
            ),
          ),
          Positioned(
            top: 60.h,
            right: 20.w,
            left: 20.w,
            child: Column(
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on_outlined, color: Colors.white),
                    Text(
                      "الرياض - حي النرجس - شارع الأمل",
                      style: AppTextStyles.mobilePlaceholdersSmall.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary, // استخدام اللون من colorScheme
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: Colors.white),
                    SizedBox(width: 90),
                    GestureDetector(
                      onTap: () {
                        //context.push(AppRouter.kNotificationRoute);
                      },
                      child: Badge(
                        alignment: Alignment.topRight,
                        child: Icon(
                          SolarIconsOutline.bell,
                          color: Theme.of(context).colorScheme.onPrimary,
                          size: 32.sp,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        decoration: InputDecoration(
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          hintText: " ابحث عن " ,
                            hintStyle: AppTextStyles.mobilePlaceholdersSmall
                                .copyWith(color: AppColors.secondary),
                            prefixIcon: Icon(
                              Icons.search,
                              color: AppColors.secondary,
                        ),
                      ),
                                         ),
                    ) 
                   ,SizedBox(width:16),
                  Container(
                      height: 56.h,
                      width: 56.h,
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                       child: Icon(
                        Icons.favorite, // أيقونة قلب ممتلئة
                       color: const Color.fromARGB(255, 12, 61, 112),
                       size: 24.sp,
                        ),
                   ),


                 ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

        


