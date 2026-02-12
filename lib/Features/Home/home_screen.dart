import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_app_bar_home.dart';
import 'package:rayz_ecommerce/Features/Home/presentation/widgets/category_list.dart';
import 'package:rayz_ecommerce/Features/Home/presentation/widgets/section_header.dart';
import 'presentation/widgets/banner_widget.dart';
import 'presentation/widgets/product_list.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF5F5F5), // تعيين لون خلفية الصفحة
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(206.h), // تحديد ارتفاع الـ AppBar
        child: CustomAppBarHome(), // استدعاء الـ CustomAppBarHome في appBar
    ) 
    );
   }
  }