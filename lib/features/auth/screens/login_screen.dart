// features/auth/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/user_model.dart';
import '../../../services/user_provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  UserRole _selectedRole = UserRole.farmer;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.login),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme(themeProvider.themeMode != ThemeMode.dark);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset('assets/images/agri_login.png', height: 200),
            SizedBox(height: 20),
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'নাম',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: Strings.phoneNumber,
                border: OutlineInputBorder(),
                suffixIcon: VoiceButton(
                  onResult: (result) {
                    setState(() {
                      _phoneController.text = result;
                    });
                  },
                ),
              ),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField<UserRole>(
              value: _selectedRole,
              items: UserRole.values.map((role) {
                return DropdownMenuItem<UserRole>(
                  value: role,
                  child: Text(_getRoleName(role)),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedRole = value!;
                });
              },
              decoration: InputDecoration(
                labelText: 'ভূমিকা',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
              onPressed: () {
                // Simulate login
                setState(() {
                  _isLoading = true;
                });

                // After successful login, set the user
                final user = UserModel(
                  id: '1',
                  phoneNumber: _phoneController.text,
                  role: _selectedRole,
                  name: _nameController.text,
                );
                userProvider.setUser(user);

                setState(() {
                  _isLoading = false;
                });
              },
              child: Text(Strings.login),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
              ),
            ),
            SizedBox(height: 10),
            TextButton(
              onPressed: () {
                // Navigate to registration screen
              },
              child: Text(Strings.register),
            ),
          ],
        ),
      ),
    );
  }

  String _getRoleName(UserRole role) {
    switch (role) {
      case UserRole.farmer:
        return 'কৃষক';
      case UserRole.retailer:
        return 'খুচরা বিক্রেতা';
      case UserRole.customer:
        return 'গ্রাহক';
      case UserRole.admin:
        return 'অ্যাডমিন';
      case UserRole.agent:
        return 'এজেন্ট';
      case UserRole.expert:
        return 'বিশেষজ্ঞ';
      default:
        return 'অজানা';
    }
  }
}