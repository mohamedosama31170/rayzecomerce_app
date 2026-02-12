import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:rayz_ecommerce/Core/utils/app_text_styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isOutlined = false,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  final String text;
  final VoidCallback? onPressed;
  final bool isOutlined;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null;

    final Color effectiveBackgroundColor =
        backgroundColor ??
        (isOutlined
            ? Colors.transparent
            : (isEnabled
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.secondary));

    final Color effectiveTextColor =
        textColor ??
        (isOutlined
            ? Theme.of(context).colorScheme.primary
            : (isEnabled
                  ? Theme.of(context).colorScheme.onPrimary
                  : Theme.of(context).colorScheme.onSecondary));

    final BorderSide border = isOutlined
        ? BorderSide(
            color: borderColor ?? Theme.of(context).colorScheme.primary,
            width: 1,
          )
        : BorderSide.none;

    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: effectiveBackgroundColor,
          foregroundColor: effectiveTextColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
            side: border,
          ),
          elevation: 0,
          disabledBackgroundColor: effectiveBackgroundColor,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: AppTextStyles.mobileButtonsRegular.copyWith(
            color: effectiveTextColor,
          ),
        ),
      ),
    );
  }
}
