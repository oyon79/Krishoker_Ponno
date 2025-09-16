// features/dashboard/dashboard_screen.dart (updated)
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/strings.dart';
import '../../core/utils/theme_provider.dart';
import '../../core/widgets/voice_button.dart';
import '../../services/user_provider.dart';
import '../../models/user_model.dart'; // ADD THIS IMPORT
import '../farmer/screens/farmer_dashboard.dart';
import '../retailer/screens/retailer_dashboard.dart';
import '../customer/screens/price_dashboard.dart';
import '../admin/screens/admin_dashboard.dart';
import '../agent/screens/agent_dashboard.dart';
import '../agricultural_support/screens/expert_appointment.dart';

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;

    // Determine user role and appropriate screens
    String userRole = 'farmer'; // Default
    if (user != null) {
      switch (user.role) {
        case UserRole.farmer:
          userRole = 'farmer';
          break;
        case UserRole.retailer:
          userRole = 'retailer';
          break;
        case UserRole.customer:
          userRole = 'customer';
          break;
        case UserRole.admin:
          userRole = 'admin';
          break;
        case UserRole.agent:
          userRole = 'agent';
          break;
        case UserRole.expert:
          userRole = 'expert';
          break;
      }
    }

    final Map<String, List<Widget>> _roleScreens = {
      'farmer': [
        FarmerDashboard(),
        ExpertAppointmentScreen(),
        Container(), // Placeholder for other tabs
      ],
      'retailer': [
        RetailerDashboard(),
        Container(),
        Container(),
      ],
      'customer': [
        CustomerPriceDashboard(),
        Container(),
      ],
      'agent': [
        AgentDashboard(),
        Container(),
        Container(),
      ],
      'admin': [
        AdminDashboard(),
        Container(),
        Container(),
      ],
      'expert': [
        Container(), // Expert dashboard would go here
        Container(),
      ],
    };

    final Map<String, List<BottomNavigationBarItem>> _roleNavItems = {
      'farmer': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people),
          label: 'বিশেষজ্ঞ',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.help),
          label: 'পরামর্শ',
        ),
      ],
      'retailer': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.shopping_cart),
          label: 'অর্ডার',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.rate_review),
          label: 'রেটিং',
        ),
      ],
      'customer': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.price_change),
          label: 'দাম',
        ),
      ],
      'agent': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.assignment),
          label: 'টাস্ক',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.track_changes),
          label: 'ট্র্যাকিং',
        ),
      ],
      'admin': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.people),
          label: 'ব্যবহারকারী',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.attach_money),
          label: 'দাম অনুমোদন',
        ),
      ],
      'expert': [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'হোম',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.schedule),
          label: 'অ্যাপয়েন্টমেন্ট',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat),
          label: 'চ্যাট',
        ),
      ],
    };

    void _onItemTapped(int index) {
      setState(() {
        _selectedIndex = index;
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('কৃষি সরবরাহ'),
        actions: [
          IconButton(
            icon: Icon(themeProvider.themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              themeProvider.toggleTheme(themeProvider.themeMode != ThemeMode.dark);
            },
          ),
          VoiceButton(
            onResult: (result) {
              _handleVoiceCommand(result, userRole);
            },
          ),
        ],
      ),
      body: _roleScreens[userRole]![_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: _roleNavItems[userRole]!,
        currentIndex: _selectedIndex,
        selectedItemColor: Theme.of(context).primaryColor,
        onTap: _onItemTapped,
      ),
    );
  }

  void _handleVoiceCommand(String command, String userRole) {
    if (userRole == 'farmer') {
      if (command.contains('হোম')) {
        setState(() => _selectedIndex = 0);
      } else if (command.contains('বিশেষজ্ঞ')) {
        setState(() => _selectedIndex = 1);
      } else if (command.contains('পরামর্শ')) {
        setState(() => _selectedIndex = 2);
      }
    } else if (userRole == 'retailer') {
      if (command.contains('হোম')) {
        setState(() => _selectedIndex = 0);
      } else if (command.contains('অর্ডার')) {
        setState(() => _selectedIndex = 1);
      } else if (command.contains('রেটিং')) {
        setState(() => _selectedIndex = 2);
      }
    }
    // Add more voice commands for other roles as needed
  }
}