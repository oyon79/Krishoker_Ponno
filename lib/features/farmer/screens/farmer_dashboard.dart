// features/farmer/screens/farmer_dashboard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class FarmerDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'স্বাগতম, কৃষক!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            // Quick actions
            Row(
              children: [
                Expanded(
                  child: _buildActionCard(
                    context,
                    'পণ্য তালিকা',
                    Icons.list,
                    Colors.green,
                        () {
                      // Navigate to product listing
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildActionCard(
                    context,
                    'আদেশ দেখুন',
                    Icons.shopping_cart,
                    Colors.orange,
                        () {
                      // Navigate to orders
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: _buildActionCard(
                    context,
                    'পরামর্শ',
                    Icons.help,
                    Colors.blue,
                        () {
                      // Navigate to advice
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: _buildActionCard(
                    context,
                    'আবহাওয়া',
                    Icons.cloud,
                    Colors.purple,
                        () {
                      // Navigate to weather
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Recent activity
            Text(
              'সাম্প্রতিক কার্যক্রম',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: Icon(Icons.shopping_cart),
                    title: Text('নতুন অর্ডার: টমেটো ১০ কেজি'),
                    subtitle: Text('২ ঘন্টা আগে'),
                  ),
                  ListTile(
                    leading: Icon(Icons.notifications),
                    title: Text('আবহাওয়া সতর্কতা: বৃষ্টি的可能'),
                    subtitle: Text('৫ ঘন্টা আগে'),
                  ),
                  ListTile(
                    leading: Icon(Icons.people),
                    title: Text('কৃষি বিশেষজ্ঞের সাথে অ্যাপয়েন্টমেন্ট'),
                    subtitle: Text('কাল ১০:০০ AM'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: VoiceButton(
        onResult: (result) {
          // Handle voice input for farmer
          _handleFarmerVoiceCommand(result, context);
        },
      ),
    );
  }

  Widget _buildActionCard(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Icon(icon, size: 40, color: color),
              SizedBox(height: 10),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }

  void _handleFarmerVoiceCommand(String command, BuildContext context) {
    if (command.contains('পণ্য') || command.contains('তালিকা')) {
      // Navigate to product listing
    } else if (command.contains('আদেশ')) {
      // Navigate to orders
    } else if (command.contains('পরামর্শ')) {
      // Navigate to advice
    }
  }
}