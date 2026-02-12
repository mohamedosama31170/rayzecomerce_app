/*
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_button.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_textfield.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';

class ChangePasswordViewBody extends StatefulWidget {
  const ChangePasswordViewBody({super.key});

  @override
  State<ChangePasswordViewBody> createState() => _ChangePasswordViewBodyState();
}

class _ChangePasswordViewBodyState extends State<ChangePasswordViewBody> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty &&
      _passwordController.text == _confirmPasswordController.text;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 24.h),
            CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.secondary,
              child: IconButton(
                onPressed: () {
                  context.pop();
                },
                icon: Icon(SolarIconsOutline.arrowRight),
              ),
            ),
            Center(
              child: Image.asset(
                'assets/images/login&sign_header.png',
                width: 140.w,
                height: 114.h,
              ),
            ),
            SizedBox(height: 31.h),
            CustomRoundedTextField(
              controller: _passwordController,
              labelText: S.of(context).password,
              hintText: S.of(context).hinttextpassword,
              obscureText: _obscurePassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                icon: Icon(
                  _obscurePassword
                      ? SolarIconsBold.eyeClosed
                      : SolarIconsBold.eye,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(height: 16.h),
            CustomRoundedTextField(
              controller: _confirmPasswordController,
              labelText: S.of(context).confirm_password,
              hintText: S.of(context).hinttextconfirmpassword,
              obscureText: _obscureConfirmPassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscureConfirmPassword = !_obscureConfirmPassword;
                  });
                },
                icon: Icon(
                  _obscureConfirmPassword
                      ? SolarIconsBold.eyeClosed
                      : SolarIconsBold.eye,
                  color: Colors.grey,
                ),
              ),
            ),
            SizedBox(height: 32.h),
            AnimatedBuilder(
              animation: Listenable.merge([
                _passwordController,
                _confirmPasswordController,
              ]),
              builder: (context, child) {
                return CustomButton(
                  text: S.of(context).change_password,
                  onPressed: _isFormValid
                      ? () {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (context) =>
                                const PasswordChangedSuccessDialog(),
                          );
                        }
                      : null,
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class PasswordChangedSuccessDialog extends StatelessWidget {
  const PasswordChangedSuccessDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      backgroundColor: Theme.of(context).colorScheme.surface,
      surfaceTintColor: Theme.of(context).colorScheme.surface,
      child: Padding(
        padding: EdgeInsets.all(24.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/icons/success_icon.png',
              height: 53.h,
              width: 53.w,
            ),
            SizedBox(height: 10.h),
            Text(
              S.of(context).password_changed_success,
              textAlign: TextAlign.center,
              style: AppTextStyles.mobileHeadingsH2,
            ),
            SizedBox(height: 24.h),
            CustomButton(
              text: S.of(context).close,
              isOutlined: true,
              textColor: Theme.of(context).primaryColor,
              borderColor: Theme.of(context).primaryColor,
              onPressed: () {
                context.go(AppRouter.kLoginRoute);
              },
            ),
          ],
        ),
      ),
    );
  }
}
*/
