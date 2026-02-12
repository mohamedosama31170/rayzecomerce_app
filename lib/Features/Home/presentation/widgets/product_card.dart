import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:solar_icons/solar_icons.dart';
import '../../../../Core/utils/app_colors.dart';

// ignore: must_be_immutable
class ProductCard extends StatefulWidget {
  final String priceAfterSale;
  final String priceBeforeSale;
  const ProductCard({
    super.key,
    required this.priceAfterSale,
    required this.priceBeforeSale,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        //context.push(AppRouter.kDetailsRoute);
      },
      child: Container(
        height: 315.h,
        width: 196.w,
        decoration: BoxDecoration(
          color: Color(0xffFDFDFD),
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              blurRadius: 4,
              spreadRadius: 0,
              offset: Offset(0, 1),
              color: Color(0xff000000).withOpacity(.25),
            ),
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 153.h,
                width: 180.w,
                decoration: BoxDecoration(
                  color: Color(0xff000000).withOpacity(.1),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Stack(
                  children: [
                    Image.asset("assets/images/cup.png"),
                    Positioned(
                      left: 4.w,
                      top: 4.h,
                      child: CircleAvatar(
                        radius: 20,
                        backgroundColor: Theme.of(
                          context,
                        ).colorScheme.onPrimary,
                        child: IconButton(
                          onPressed: () {
                            setState(() {
                              isFav = !isFav;
                            });
                          },
                          icon: Icon(
                            isFav
                                ? SolarIconsBold.heart
                                : SolarIconsOutline.heart,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 8.h),
              Container(
                alignment: Alignment.center,
                height: 19.h,
                width: 115.w,

                decoration: BoxDecoration(
                  color: AppColors.error,
                  borderRadius: BorderRadius.circular(500),
                ),
                child: Text(
                  textAlign: TextAlign.center,
                  "منتجات من مورد مضمون",
                  style: AppTextStyles.fontSemiBold10.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
                ),
              ),
              SizedBox(height: 8.h),
              Text("حافظة حرارة", style: AppTextStyles.mobileBodySmall),
              SizedBox(height: 4.h),
              RichText(
                text: TextSpan(
                  text: widget.priceAfterSale,
                  style: AppTextStyles.mobileBodySmall.copyWith(
                    color: Theme.of(context).colorScheme.error,
                    fontFamily: "Cairo",
                  ),
                  children: [
                    TextSpan(
                      text: widget.priceBeforeSale,
                      style: AppTextStyles.mobileCaptionOverlineCaption
                          .copyWith(
                            decoration: TextDecoration.lineThrough,
                            color: Theme.of(context).colorScheme.secondary,
                            fontFamily: "Cairo",
                          ),
                    ),
                  ],
                ),
              ),
              Spacer(),
              SizedBox(
                height: 40.h,
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "إضافة الى السلة",
                        style: AppTextStyles.mobileButtonsSmall,
                      ),
                      Icon(SolarIconsOutline.addSquare),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
