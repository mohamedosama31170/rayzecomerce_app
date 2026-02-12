import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'category_item.dart';

// ignore: must_be_immutable
class CategoryList extends StatelessWidget {
  CategoryList({super.key});
  final List<String> categories = [
    "مستلزمات المطبخ",
    "أجهزة المنزل",
    "مستلزمات القهوة",
    "أطبق الطبخ",
  ];
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        categories.length,
        (index) => Flexible(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 2.w),
            child: CategoryItem(title: categories[index]),
          ),
        ),
      ),
    );
  }
}
