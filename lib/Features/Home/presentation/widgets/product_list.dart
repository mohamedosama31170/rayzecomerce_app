import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Features/Home/presentation/widgets/product_card.dart';

class ProductList extends StatelessWidget {
  final String priceAfterSale;
  final String priceBeforeSale;
  const ProductList({
    super.key,
    required this.priceAfterSale,
    required this.priceBeforeSale,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 315.h,
      child: ListView.separated(
        shrinkWrap: false,
        padding: EdgeInsets.only(bottom: 5.h, top: 4.h),

        separatorBuilder: (context, index) {
          return SizedBox(width: 12.w);
        },
        scrollDirection: Axis.horizontal,
        itemCount: 8,
        itemBuilder: (context, index) {
          return ProductCard(
            priceAfterSale: priceAfterSale,
            priceBeforeSale: priceBeforeSale,
          );
        },
      ),
    );
  }
}
