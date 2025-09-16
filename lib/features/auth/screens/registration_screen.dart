// features/auth/screens/registration_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';
import 'otp_screen.dart';

class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  String _selectedRole = 'farmer';
  bool _isLoading = false;

  final List<Map<String, dynamic>> _roles = [
    {'value': 'farmer', 'label': 'কৃষক', 'icon': Icons.agriculture},
    {'value': 'retailer', 'label': 'খুচরা বিক্রেতা', 'icon': Icons.store},
    {'value': 'customer', 'label': 'গ্রাহক', 'icon': Icons.person},
    {'value': 'agent', 'label': 'এজেন্ট', 'icon': Icons.delivery_dining},
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(Strings.register),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark
                ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme(themeProvider.themeMode != ThemeMode.dark);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Image.asset('assets/images/registration.png', height: 150),
              SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'নাম',
                  border: OutlineInputBorder(),
                  suffixIcon: VoiceButton(
                    onResult: (result) {
                      setState(() {
                        _nameController.text = result;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'দয়া করে আপনার নাম লিখুন';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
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
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'দয়া করে আপনার ফোন নম্বর লিখুন';
                  }
                  if (value.length != 11) {
                    return 'সঠিক ফোন নম্বর লিখুন';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _addressController,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: 'ঠিকানা',
                  border: OutlineInputBorder(),
                  suffixIcon: VoiceButton(
                    onResult: (result) {
                      setState(() {
                        _addressController.text = result;
                      });
                    },
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'দয়া করে আপনার ঠিকানা লিখুন';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              Text('ভূমিকা নির্বাচন করুন'),
              SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _roles.map((role) {
                  return ChoiceChip(
                    label: Text(role['label']),
                    selected: _selectedRole == role['value'],
                    onSelected: (selected) {
                      setState(() {
                        _selectedRole = role['value'];
                      });
                    },
                    avatar: Icon(role['icon'], size: 18),
                  );
                }).toList(),
              ),
              SizedBox(height: 20),
              _isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    setState(() => _isLoading = true);
                    // Process registration and navigate to OTP screen
                    Future.delayed(Duration(seconds: 2), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => OtpScreen()),
                      );
                    });
                  }
                },
                child: Text('নিবন্ধন সম্পন্ন করুন'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}