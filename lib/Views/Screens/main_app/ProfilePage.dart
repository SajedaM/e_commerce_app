import 'package:e_commerce_app/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../utils/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightPrimaryBackground,
      appBar: AppBar(
        title: const Text(
          "My Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        leading: IconButton(
          icon: SvgPicture.asset(AppAssets.arrowBackIcon, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          children: [
            Center(
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryColor,
                        width: 3,
                      ),
                    ),
                    child: const CircleAvatar(
                      radius: 50,
                      backgroundImage: AssetImage(AppAssets.profileIcon),
                      backgroundColor: AppColors.lightPrimaryBackground,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Sajeda momani",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.blackColor,
                    ),
                  ),
                  const Text(
                    "sajedamoma@gmail.com",
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryTextColor,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  _buildProfileItem(
                    icon: AppAssets.iconUser,
                    title: "Edit Profile",
                    onTap: () {},
                  ),
                  _divider(),
                  _buildProfileItem(
                    icon: AppAssets.iconCart,
                    title: "My Orders",
                    onTap: () {},
                  ),
                  _divider(),
                  _buildProfileItem(
                    icon: AppAssets.iconHeart,
                    title: "My Favorites",
                    onTap: () {},
                  ),
                  _divider(),
                  _buildProfileItem(
                    icon: AppAssets.iconBell,
                    title: "Notifications",
                    onTap: () {},
                  ),
                  _divider(),
                  _buildProfileItem(
                    icon: AppAssets.sittingIcon,
                    title: "Settings",
                    onTap: () {},
                  ),
                  _divider(),
                  _buildProfileItem(
                    icon: AppAssets.logoutIcon,
                    title: "Logout",
                    onTap: () {},
                    iconColor: AppColors.errorColor,
                    textColor: AppColors.errorColor,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem({
    required String icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = AppColors.primaryColor,
    Color textColor = AppColors.blackColor,
  }) {
    return ListTile(
      leading: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: AppColors.backgroundIcons,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            icon,
            width: 22,
            height: 22,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: textColor,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios,
        color: AppColors.secondaryTextColor,
        size: 18,
      ),
      onTap: onTap,
    );
  }

  Widget _divider() {
    return const Divider(
      height: 1,
      color: AppColors.backgroundIcons,
      thickness: 1,
      indent: 20,
      endIndent: 20,
    );
  }
}
