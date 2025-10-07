import 'package:e_commerce_app/Views/Screens/Regestration_screens/welcomeBack.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce_app/Views/widgets/primary_button.dart';
import 'package:e_commerce_app/utils/app_colors.dart';
import '../../widgets/OTPInputWidget.dart';

class OtpVerification extends StatelessWidget {
  const OtpVerification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.blackColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),
              const Text(
                "OTP Verification",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blackColor,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                "we sent your code to +1898 860***\nThis code will expired in 00:13",
                style: TextStyle(
                  fontSize: 19,
                  color: AppColors.secondaryTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              OTPInputWidget(),
              const SizedBox(height: 70),
              PrimaryButton(
                text: "Continue",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const WelcomeBack()),
                  );
                },
              ),
              const SizedBox(height: 70),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.secondaryTextColor),
                child: const Text(
                  "Resend OTP Code",
                  style: TextStyle(
                    fontSize: 17,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
