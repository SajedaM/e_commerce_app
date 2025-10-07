import 'package:flutter/material.dart';
import 'package:e_commerce_app/Views/Screens/Regestration_screens/ForgetPassword.dart';
import 'package:e_commerce_app/Views/widgets/primary_button.dart';
import 'package:e_commerce_app/Views/widgets/social_icon_button.dart';
import 'package:e_commerce_app/utils/app_colors.dart';

import '../../../utils/app_assets.dart';
import '../../widgets/custom_text_form_field.dart';


class WelcomeBack extends StatefulWidget {
  const WelcomeBack({super.key});

  @override
  State<WelcomeBack> createState() => _WelcomeBackState();
}

class _WelcomeBackState extends State<WelcomeBack> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;
  bool isChecked = false;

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
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w600,
                    color: AppColors.blackColor,
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  "Sign in with your email and password\n or continue with social media",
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
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter your email";
                    } else if (!value.contains("@")) {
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
                    if (value == null || value.isEmpty) {
                      return "Enter your password";
                    } else if (value.length < 3) {
                      return "Password must be at least 3 characters";
                    }
                    return null;
                  },),
                const SizedBox(height: 35),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 40,
                      height: 20,
                      child: Checkbox(
                        value: isChecked,
                        activeColor: AppColors.primaryColor,
                        onChanged: (bool? value) {
                          setState(() {
                            isChecked = value ?? false;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      "Remember me",
                      style: TextStyle(
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (
                              context) => const ForgetPassword()),
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors
                            .secondaryTextColor,
                      ),
                      child: const Text("Forget Password", style: TextStyle(
                          decoration: TextDecoration.underline)),
                    ),
                  ],
                ),
                const SizedBox(height: 35),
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
                          builder: (context) => ForgetPassword(),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 100),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIconButton(
                      iconPath: 'assets/icons/google-icon.svg',
                      onPressed: () {},
                    ),
                    SocialIconButton(
                      iconPath: 'assets/icons/facebook-2.svg',
                      onPressed: () {},
                    ),
                    SocialIconButton(
                      iconPath: 'assets/icons/twitter.svg',
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(
                        fontSize: 15,
                        color: AppColors.secondaryTextColor,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.primaryColor,
                      ),
                      child: const Text("Sign Up"),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}