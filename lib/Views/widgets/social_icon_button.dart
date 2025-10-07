import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../utils/app_colors.dart';

class SocialIconButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onPressed;

  const SocialIconButton({required this.iconPath, required this.onPressed, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      decoration: const BoxDecoration(
        color: AppColors.backgroundIcons,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: SvgPicture.asset(iconPath, width: 20, height: 20),
        onPressed: onPressed,
      ),
    );
  }
}