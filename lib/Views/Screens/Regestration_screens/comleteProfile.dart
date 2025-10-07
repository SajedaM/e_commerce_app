import 'package:e_commerce_app/Views/widgets/custom_text_form_field.dart';
import 'package:e_commerce_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/Views/Screens/Regestration_screens/OTPVerification.dart';
import 'package:e_commerce_app/Views/widgets/primary_button.dart';
import 'package:e_commerce_app/utils/app_colors.dart';


class CompleteProfile extends StatefulWidget {
  const CompleteProfile({super.key, required String email});

  @override
  State<CompleteProfile> createState() => _CompleteProfileState();
}

class _CompleteProfileState extends State<CompleteProfile> {
  final _formKey = GlobalKey<FormState>();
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
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 30),
                const Text(
                  "Complete Profile",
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
                const SizedBox(height: 50),
                CustomTextFormField(
                    label: 'First Name',
                    hint: 'Enter your first name',
                    iconPath: AppAssets.iconProfile),
                const SizedBox(height: 40),
                CustomTextFormField(
                    label: 'Last Name',
                    hint: 'Enter your last name',
                    iconPath: AppAssets.iconProfile),
                const SizedBox(height: 40),
                CustomTextFormField(
                    label: 'Phone Number',
                    hint: 'Enter your phone number',
                    iconPath: AppAssets.iconPhone,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter your phone number";
                      } else if (value.length < 10) {
                        return "Phone number must be at least 10 numbers";
                      }
                    return null;
                  },),
                const SizedBox(height: 40),
                CustomTextFormField(
                    label: 'Address',
                    hint: 'Enter your phone address',
                    iconPath: AppAssets.iconAddress),
                const SizedBox(height: 70),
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
                          builder: (context) => const OtpVerification(),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 30),
                const Text(
                  "By continuing your confirm that you agree\n with our Team and Condition",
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
  }
}