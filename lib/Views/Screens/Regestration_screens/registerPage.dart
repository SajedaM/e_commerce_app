import 'package:e_commerce_app/Views/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/Views/Screens/Regestration_screens/comleteProfile.dart';
import 'package:e_commerce_app/utils/app_colors.dart';
import 'package:e_commerce_app/Views/widgets/primary_button.dart';
import 'package:e_commerce_app/Views/widgets/social_icon_button.dart';


class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.blackColor),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Register Account",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Complete your details or continue \nwith social media",
                  style: TextStyle(
                    fontSize: 19,
                    color: AppColors.secondaryTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 70),
                CustomTextFormField(
                  controller: emailController,
                  label: "Email",
                  hint: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                  validator: (value){
                    if (value == null || value.isEmpty){
                      return "Please enter your email";
                    } else if (!value.contains("@")){
                      return "Enter a valid email";
                    }
                    return null;
                  },
                  iconPath: AppAssets.iconEmail,
                ),
                const SizedBox(height: 40),
                CustomTextFormField(
                  controller: passwordController,
                    label: "Password",
                    hint: "Enter your password",
                    iconPath: AppAssets.iconPassword,
                isPassword: true,
                validator: (value) {
                if (value == null || value.isEmpty){
                  return "Enter your password";
                } else if (value.length < 3){
                  return "Password must be at least 3 characters";
                }
                return null;
                },),
                const SizedBox(height: 40),
                CustomTextFormField(
                  controller: confirmPasswordController,
                  label: "Confirm Password",
                  hint: "Re-enter your password",
                  iconPath: AppAssets.iconPassword,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty){
                      return "Re-enter your password";
                    } else if (value != passwordController.text){
                      return "Password do not match";
                    }
                    return null;
                  },),
                const SizedBox(height: 55),
                PrimaryButton(
                  text: 'Continue',
                  isLoading: isLoading,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      setState(() => isLoading = true);

                      await Future.delayed(const Duration(seconds: 1));

                      setState(() => isLoading = false);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CompleteProfile(email: emailController.text),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 80),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIconButton(
                      iconPath: 'assets/icons/google-icon.svg',
                      onPressed: (){},
                    ),
                    SocialIconButton(
                      iconPath: 'assets/icons/facebook-2.svg',
                      onPressed: (){},
                    ),
                    SocialIconButton(
                      iconPath: 'assets/icons/twitter.svg',
                      onPressed: (){},
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text(
                  "By continuing you confirm that you agree",
                  style: TextStyle(
                    fontSize: 15,
                    color: AppColors.secondaryTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }}