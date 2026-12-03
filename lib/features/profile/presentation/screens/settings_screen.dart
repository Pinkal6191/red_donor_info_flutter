import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:red_donor_info_flutter/core/util/strings.dart';

import 'package:red_donor_info_flutter/core/util/user_cubit.dart';
import 'package:red_donor_info_flutter/features/profile/domain/repositories/profile_repository.dart';
import 'package:red_donor_info_flutter/features/auth/data/models/login_response_model.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> _launchInBrowserView(Uri url) async {
    try {
      // If it's a web URL, we can use inAppBrowserView
      if (url.scheme == 'http' || url.scheme == 'https') {
        if (!await launchUrl(url, mode: LaunchMode.inAppBrowserView)) {
          throw Exception('Could not launch $url');
        }
      } else {
        // For market:// or other schemes, use externalApplication
        if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
          throw Exception('Could not launch $url');
        }
      }
    } catch (e) {
      debugPrint("Error launching URL: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final storage = const FlutterSecureStorage();
    return BlocBuilder<UserCubit, Userdatum?>(
      builder: (context, user) {
        final isLoggedIn = user != null;

        return Scaffold(
          appBar: AppBar(
            title: const Text("Settings", style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            )),
            backgroundColor: Colors.red,
            leading: const BackButton(color: Colors.white),
            actions: [
              IconButton(
                icon: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  padding: const EdgeInsets.all(8.0),
                  child: const Icon(Icons.person_outline, color: Colors.white),
                ),
                onPressed: () {
                  if (!isLoggedIn) {
                    Navigator.pushNamed(context, '/login');
                  } else {
                    Navigator.pushNamed(context, '/edit_profile');
                  }
                },
              ),
            ],
          ),
          body: ListView(
            children: [
              _buildItem(context, title: "Edit Profile", onTap: () {
                if (!isLoggedIn) {
                  Navigator.pushNamed(context, '/login');
                } else {
                  Navigator.pushNamed(context, '/edit_profile');
                }
              }),
              _buildItem(context, title: "Change Password", onTap: () {
                if (!isLoggedIn) {
                  Navigator.pushNamed(context, '/login');
                } else {
                  Navigator.pushNamed(context, '/change_password');
                }
              }),
              _buildItem(context, title: "Rate App", onTap: () async {
                final url = Uri.parse("https://play.google.com/store/apps/developer?id=Mr.+V+Solutions");
                await _launchInBrowserView(url);
              }),
              _buildItem(context, title: "Invite Friends", onTap: () {
                Share.share('Check out the RedDonor app to find blood donors near you! Download it here: http://reddonor.info');
              }),
              _buildItem(context, title: "Terms & Conditions", onTap: () async {
                await _launchInBrowserView(Uri.parse(AppStrings.strTermsURL));
              }),
              _buildItem(context, title: "Privacy Policy", onTap: () async {
                await _launchInBrowserView(Uri.parse(AppStrings.strTermsURL));
              }),
              _buildItem(context, title: "More Apps", onTap: () async {
                await _launchInBrowserView(Uri.parse(AppStrings.strMoreAppURL));
              }),
              const Divider(thickness: 8, color: Color(0xFFF0F1F1)),
              if (isLoggedIn)
                ListTile(
                  title: const Text("Log out", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  onTap: () async {
                    if (user != null) {
                      await ProfileRepository().signout(user.donorId.toString());
                    }
                    await storage.delete(key: 'access_token');
                    context.read<UserCubit>().logout();
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildItem(BuildContext context, {required String title, VoidCallback? onTap}) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}