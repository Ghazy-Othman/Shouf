// screens/profile/profile_page.dart
import 'package:flutter/material.dart';
import 'package:plat/screens/become_vendor_screen.dart';
import 'package:plat/screens/update_vendor_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:plat/screens/ChangePasswordScreen.dart';
import 'package:plat/services/auth_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _userName = 'Loading..';
  String _userEmail = 'Loading..';
  final String _userImageUrl =
      'https://via.placeholder.com/150'; // استبدلها بصورة المستخدم الفعلية

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString('userName') ?? 'Not available';
    final email = prefs.getString('userEmail') ?? 'Not available';

    setState(() {
      _userName = name;
      _userEmail = email;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(_userImageUrl),
              ),
              const SizedBox(height: 20),

              Text(
                _userName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                _userEmail,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),

              _buildProfileOption(
                context,
                icon: Icons.edit,
                text: 'Become a Vendor',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const BecomeVendorScreen(),
                    ),
                  );
                },
              ),

              _buildProfileOption(
                context,
                icon: Icons.edit,
                text: 'update  profile vendor',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const UpdateVendorScreen(),
                    ),
                  );
                },
              ),
              _buildProfileOption(
                context,
                icon: Icons.lock,
                text: 'change password',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const ChangePasswordScreen(),
                    ),
                  );
                },
              ),
              _buildProfileOption(
                context,
                icon: Icons.logout,
                text: 'Sign out',
                onTap: () async {
                  await AuthService.logout();
                  if (mounted) {
                    Navigator.of(context).pushReplacementNamed('/login');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileOption(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      elevation: 2,
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(text),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
