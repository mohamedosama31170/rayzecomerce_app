import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});
  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  int _currentPage = 0;
  Timer? _timer;
  List<String> banners = [
    "assets/images/banner.png",
    "assets/images/banner.png",
    "assets/images/banner.png",
    "assets/images/banner.png",
  ];
  final PageController _pageViewController = PageController();
  void _startAutoScroll() {
    _timer = Timer.periodic(Duration(seconds: 2), (Timer tiemr) {
      if (_currentPage < banners.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      if (_pageViewController.hasClients) {
        _pageViewController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeIn,
        );
      }
    });
  }

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
    _pageViewController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 230.h,
          child: PageView.builder(
            padEnds: true,
            controller: _pageViewController,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentPage = index;
              });
            },
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                child: SizedBox(
                  height: 208.h,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12.r),
                        child: Image.asset(
                          banners[index],
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 16.h,
                        right: 16.w,
                        left: 202.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "أطقم تشرح الصدر",
                              style: AppTextStyles.mobileHeadingsH1.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              "ستايل أنيق لكل سفرة",
                              style: AppTextStyles.mobileBodyRegularP.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            ElevatedButton(
                              style: ButtonStyle(
                                backgroundColor: WidgetStateProperty.all(
                                  Colors.white,
                                ),
                                shape: WidgetStateProperty.all(
                                  RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                ),
                              ),
                              onPressed: () {},
                              child: Text(
                                "تسوق الان",
                                style: AppTextStyles.mobileButtonsRegular
                                    .copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primary,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 16.h),
        SmoothPageIndicator(
          controller: _pageViewController,
          count: banners.length,
          effect: ExpandingDotsEffect(
            dotColor: Theme.of(context).colorScheme.secondary,
            dotHeight: 8.h,
            dotWidth: 8.w,
            radius: 8.r,
            expansionFactor: 9,
          ),
        ),
      ],
    );
  }
}
