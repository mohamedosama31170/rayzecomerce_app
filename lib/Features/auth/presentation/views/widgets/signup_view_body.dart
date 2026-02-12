
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rayz_ecommerce/Core/utils/app_router.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_button.dart';
import 'package:rayz_ecommerce/Core/widgets/custom_textfield.dart';
import 'package:rayz_ecommerce/Core/widgets/or_divider.dart';
import 'package:rayz_ecommerce/generated/l10n.dart';
import 'package:solar_icons/solar_icons.dart';

class SignupViewBody extends StatefulWidget {
  const SignupViewBody({super.key});

  @override
  State<SignupViewBody> createState() => _SignupViewBodyState();
}

class _SignupViewBodyState extends State<SignupViewBody> {
  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  bool get _isFormValid =>
      _firstNameController.text.isNotEmpty &&
      _lastNameController.text.isNotEmpty &&
      _emailController.text.isNotEmpty &&
      _phoneController.text.isNotEmpty &&
      _passwordController.text.isNotEmpty &&
      _confirmPasswordController.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
      return Column(
      children: [
  SizedBox(height: 24),
  Center(
    child: Image.asset(
      'assets/images/login&sign_header.png',
      height: 120.h,
    ),
   ),
    SizedBox(height: 24.h),
    Row(
    children: [
      Expanded(
        child: CustomRoundedTextField(
          hintText:S.of(context).hinttextname,
          labelText: S.of(context).first_name,
          
          ),
      ), 
          Expanded(
            child: CustomRoundedTextField(
                      controller: _lastNameController,
                      labelText: S.of(context).last_name,
                      hintText: S.of(context).hinttextfamily,
                    ),
          ),// Example for hintText
    ],
  ), 
   SizedBox(height: 16.h),
            CustomRoundedTextField(
            
              labelText: S.of(context).confirm_password,
              hintText: S.of(context).hinttextconfirmpassword,
              obscureText: obscureConfirmPassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscureConfirmPassword = !obscureConfirmPassword;
                  });
                },
                icon: Icon(
                  obscureConfirmPassword
                      ? SolarIconsBold.eyeClosed
                      : SolarIconsBold.eye,
                  color: Colors.grey,
                ),
              ),
            ),
     


        
        
        
        
         
     ] 
   );  
  }  
}
