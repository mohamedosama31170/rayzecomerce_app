
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_button.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_textfield.dart';
import 'package:rayz_ecommerce/Core/widgets/or_divider.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  bool obscurePassword = true;
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _emailController.text.isNotEmpty && _passwordController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Center(
                  child: Image.asset(
                    'assets/images/login&sign_header.png',
                    width: 140.w,
                    height: 114.h,
                  ),
                ),
                SizedBox(height: 31.h),
                CustomRoundedTextField(
                  controller: _emailController,
                  labelText: S.of(context).email,
                  hintText: S.of(context).hinttextemail,
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 16.h),
                CustomRoundedTextField(
                  controller: _passwordController,
                  labelText: S.of(context).password,
                  hintText: S.of(context).hinttextpassword,
                  obscureText: obscurePassword,
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                    icon: Icon(
                      obscurePassword
                          ? SolarIconsBold.eyeClosed
                          : SolarIconsBold.eye,
                      color: Colors.grey,
                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                InkWell(
                  onTap: () {
                    //context.push(AppRouter.kforgetRoute);//
                  },
                  child: Text(
                    S.of(context).forget_password,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                AnimatedBuilder(
                  animation: Listenable.merge([
                    _emailController,
                    _passwordController,
                  ]),
                  builder: (context, child) {
                    return CustomButton(
                      text: S.of(context).login,
                      onPressed: _isFormValid
                          ? () {
                              // context.go(AppRouter.kBottomNavBarRoute);// 
                            }
                          : null,
                    );
                  },
                ),
                const OrDivider(),
                CustomButton(
                  text: S.of(context).register,
                  isOutlined: true,
                  onPressed: () {
                    // Navigate to register if needed
                    GoRouter.of(
                      context,
                    );
                    //pushReplacement(AppRouter.kSignupRoute);//
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

