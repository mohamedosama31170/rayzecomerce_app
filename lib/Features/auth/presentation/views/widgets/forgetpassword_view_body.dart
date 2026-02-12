/*
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_button.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_textfield.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';

 class ForgetpasswordViewBody extends StatefulWidget {
  const ForgetpasswordViewBody({super.key});
  @override
  State<ForgetpasswordViewBody> createState() => _ForgetpasswordViewBodyState();
}

class _ForgetpasswordViewBodyState extends State<ForgetpasswordViewBody> {
  late TextEditingController _forgetaccountpassword;
  int seconds = 30;
  Timer? timer;
  bool isTimerStarted = false;

  void startTimer() {
    timer?.cancel();
    setState(() {
      seconds = 5;
      isTimerStarted = true;
    });
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (seconds == 0) {
        timer.cancel();
        setState(() {
          isTimerStarted = false;
        });
        GoRouter.of(context).push(AppRouter.kChangePasswordRoute);
      } else {
        setState(() {
          seconds--;
        });
      }
    });
  }

  @override
  void initState() {
    _forgetaccountpassword = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _forgetaccountpassword.dispose();
    timer?.cancel();
    super.dispose();
  }

  bool get isFormValid => _forgetaccountpassword.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp),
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
                  height: 116.sp,
                  width: 140.sp,
                ),
              ),
              SizedBox(height: 24.sp),
              CustomRoundedTextField(
                controller: _forgetaccountpassword,
                labelText: S.of(context).Enter_email_related_to_account,
                hintText: S.of(context).Enter_email_related_to_account,
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) {
                  setState(() {});
                },
              ),
              SizedBox(height: 8.h),
              Row(
                children: [
                  Text(
                    S.of(context).Nomessage,
                    style: AppTextStyles.mobileBodySmall.copyWith(
                      color: Theme.of(
                        context,
                      ).colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Text(
                      S.of(context).resend,
                      style: AppTextStyles.mobileBodySmall.copyWith(
                        color: Theme.of(
                          context,
                        ).colorScheme.onSurface.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              CustomButton(
                text: isTimerStarted ? "$seconds ثانية" : S.of(context).send,
                onPressed: (isFormValid && !isTimerStarted)
                    ? () {
                        startTimer();
                      }
                    : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 */
