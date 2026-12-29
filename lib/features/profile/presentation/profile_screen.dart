import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ims_task/assets_helper/app_colors.dart';
import 'package:ims_task/common_widget/custom_button.dart';
import 'package:ims_task/constants/app_constants.dart';
import 'package:ims_task/constants/text_font_style.dart';
import 'package:ims_task/features/profile/model/profile_response_model.dart'; // path miliye nio
import 'package:ims_task/helpers/di.dart';
import 'package:ims_task/helpers/rx_error.dart';
import 'package:ims_task/helpers/toast.dart';
import 'package:ims_task/networks/api_acess.dart';
import 'package:ims_task/welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    profileRXObj.profileRX();
  }

  bool isLoading = false;
  Future<void> _logout() async {
    setState(() {
      isLoading = true;
    });
    logoutRxObj.logoutRx().then((value) async {
      if (value) {
        setState(() {
          isLoading = false;
        });
        await appData.remove(kKeyAccessToken);
        await appData.write(kKeyIsLoggedIn, false);
        if (!mounted) return;
        Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
          MaterialPageRoute(builder: (_) => const WelcomeScreen()),
          (_) => false,
        );
      } else {
        setState(() {
          isLoading = false;
        });
        ToastUtil.showShortToast("Failed to logout.");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: StreamBuilder<ProfileResponseModel>(
          stream: profileRXObj.dataFetcher.stream,
          builder: (context, snapshot) {
            final user = snapshot.data?.data;
            if (!snapshot.hasError && user == null) {
              return const Center(child: CircularProgressIndicator());
            }

            return ListView(
              padding: EdgeInsets.all(24.r),
              children: [
                if (snapshot.hasError) ...[
                  Text(
                    errorMessage(snapshot.error),
                    textAlign: TextAlign.center,
                    style: TextFontStyle.authSubtitle,
                  ),
                  TextButton(
                    onPressed: () => profileRXObj.profileRX(),
                    child: Text('Retry', style: TextFontStyle.authLink),
                  ),
                ] else ...[
                  CircleAvatar(
                    radius: 48.r,
                    backgroundColor: AppColors.primaryColor,
                    child: Text(
                      (user!.name?.isNotEmpty ?? false)
                          ? user.name![0].toUpperCase()
                          : '?',
                      style: TextFontStyle.authTitle,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    user.name ?? '',
                    textAlign: TextAlign.center,
                    style: TextFontStyle.authTitle,
                  ),
                  SizedBox(height: 24.h),
                  _tile(Icons.email, 'Email', user.email),
                  _tile(Icons.badge, 'Role', user.role),
                  _tile(
                    Icons.verified_user,
                    'Status',
                    user.isActive == true ? 'Active' : 'Inactive',
                  ),
                ],
                SizedBox(height: 24.h),
                CustomButton(
                  text: 'Logout',
                  bgColor: AppColors.warmAccentDark,
                  borderColor: AppColors.warmAccentDark,
                  onTap: _logout,
                  isLoading: isLoading,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tile(IconData icon, String label, String? value) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryColor),
        title: Text(label, style: TextFontStyle.authHint),
        subtitle: Text(value ?? '-', style: TextFontStyle.authInput),
      ),
    );
  }
}
