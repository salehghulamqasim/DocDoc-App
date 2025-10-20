import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/helpers/spacing.dart';
import 'package:flutter_application_1/core/theming/styles.dart';
import 'package:flutter_application_1/core/widgets/app_text_button.dart';
import 'package:flutter_application_1/core/widgets/app_text_form_field.dart';
import 'package:flutter_application_1/features/login/ui/widgets/already_have_account_text.dart';
import 'package:flutter_application_1/features/login/ui/widgets/terms_and_conditions_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formkey = GlobalKey<FormState>();
  //the above formkey is used to validate the form fields
  //globalkey is used to identify the form widget
  //in easy words we can say that formkey is used to validate the form fields
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 30.h),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.topStart,
                  child: Text(
                    'Welcome Back',
                    style: TextStyles.font24BlueBold,
                  ),
                ),
                verticalSpace(8.h), //from spacing.dart file helper
                Text(
                  'We\'re excited to have you back, can\'t wait to see what you\'ve been up to since you last logged in.',
                  style: TextStyles.font14GrayRegular,
                ),
                verticalSpace(36),
                Form(
                    key:
                        formkey, //this is used to validate the form fields ,we created it above
                    child: Column(
                      children: [
                        AppTextFormField(hintText: "Email"),
                        verticalSpace(16.h),
                        AppTextFormField(hintText: "Password"),
                        // here we add fogrotpassowrd andcheckboxforrememberme
                        Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: Text(
                            "Forgot Password?",
                            style: TextStyles.font13BlueRegular,
                          ),
                        ),
                        verticalSpace(36.h),
                        AppTextButton(
                            buttonText: "Login",
                            textStyle: TextStyles.font16WhiteSemiBold,
                            onPressed: () {
                              if (formkey.currentState!.validate()) {
                                //if the form is valid then we can do whatever we want
                                //in this case we are just showing a snackbar
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Processing Data'),
                                  ),
                                );
                              }
                            }),
                        verticalSpace(16.h),
                        TermsAndConditionsText(),
                        verticalSpace(36.h),
                        AlreadyHaveAccountText(),
                        // TextFormField(
                        //   decoration: InputDecoration(
                        //     hintText: 'Password',
                        //     border: OutlineInputBorder(
                        //       borderRadius: BorderRadius.circular(12.r),
                        //     ),
                        //   ),
                        // ),
                      ],
                    ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
