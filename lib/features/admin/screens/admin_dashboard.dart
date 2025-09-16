// features/admin/screens/admin_dashboard.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  int _selectedTab = 0;
  List<Map<String, dynamic>> _pendingUsers = [
    {
      'name': 'রবিন মিয়া',
      'role': 'এজেন্ট',
      'phone': '০১৭১২৩৪৫৬৭৮',
      'address': 'মিরপুর, ঢাকা',
    },
    {
      'name': 'সালমান খান',
      'role': 'ড্রাইভার',
      'phone': '০১৮১২৩৪৫৬৭৮',
      'address': 'উত্তরা, ঢাকা',
    },
    {
      'name': 'জামিল আহমেদ',
      'role': 'কৃষি বিশেষজ্ঞ',
      'phone': '০১৯১২৩৪৫৬৭৮',
      'address': 'গুলশান, ঢাকা',
    },
  ];

  List<Map<String, dynamic>> _pendingPrices = [
    {
      'product': 'আলু',
      'minPrice': 20,
      'maxPrice': 30,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
    },
    {
      'product': 'টমেটো',
      'minPrice': 40,
      'maxPrice': 60,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
    },
    {
      'product': 'পেঁয়াজ',
      'minPrice': 50,
      'maxPrice': 70,
      'unit': 'কেজি',
      'submittedBy': 'কৃষক সমিতি',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('অ্যাডমিন ড্যাশবোর্ড'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () {
              // Navigate to notifications
            },
          ),
          VoiceButton(
            onResult: (result) {
              _handleAdminVoiceCommand(result, context);
            },
          ),
        ],
      ),
      body: _getSelectedTab(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) {
          setState(() {
            _selectedTab = index;
          });
        },
        items: [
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
      ),
    );
  }

  Widget _getSelectedTab() {
    switch (_selectedTab) {
      case 0:
        return _buildHomeTab();
      case 1:
        return _buildUsersTab();
      case 2:
        return _buildPriceApprovalTab();
      default:
        return _buildHomeTab();
    }
  }

  Widget _buildHomeTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'স্বাগতম, অ্যাডমিন!',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('মোট ব্যবহারকারী', '১৫০', Colors.blue),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('অনুমোদন pending', '৩', Colors.orange),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('দাম অনুমোদন', '৩', Colors.purple),
              ),
              SizedBox(width: 10),
              Expanded(
                child: _buildStatCard('সক্রিয় অর্ডার', '১২', Colors.green),
              ),
            ],
          ),
          SizedBox(height: 20),
          Text(
            'সাম্প্রতিক কার্যক্রম',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: Icon(Icons.person_add, color: Colors.blue),
                  title: Text('নতুন এজেন্ট নিবন্ধন'),
                  subtitle: Text('রবিন মিয়া, মিরপুর, ঢাকা'),
                  trailing: Text('১ ঘন্টা আগে'),
                ),
                ListTile(
                  leading: Icon(Icons.attach_money, color: Colors.green),
                  title: Text('নতুন দাম প্রস্তাব'),
                  subtitle: Text('আলু: ২০-৩০ টাকা/কেজি'),
                  trailing: Text('২ ঘন্টা আগে'),
                ),
                ListTile(
                  leading: Icon(Icons.shopping_cart, color: Colors.orange),
                  title: Text('নতুন অর্ডার স্থাপিত'),
                  subtitle: Text('অর্ডার #1234, করিম স্টোর'),
                  trailing: Text('৩ ঘন্টা আগে'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Card(
      color: color.withOpacity(0.1),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
            ),
            SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(color: color),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUsersTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ব্যবহারকারী ব্যবস্থাপনা',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'অনুমোদনের জন্য ব্যবহারকারী:',
            style: TextStyle(fontSize: 16),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _pendingUsers.length,
              itemBuilder: (context, index) {
                final user = _pendingUsers[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user['name'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text('ভূমিকা: ${user['role']}'),
                        SizedBox(height: 4),
                        Text('ফোন: ${user['phone']}'),
                        SizedBox(height: 4),
                        Text('ঠিকানা: ${user['address']}'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                // Reject user
                              },
                              child: Text('প্রত্যাখ্যান'),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {
                                // Approve user
                              },
                              child: Text('অনুমোদন'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceApprovalTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'দাম অনুমোদন',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _pendingPrices.length,
              itemBuilder: (context, index) {
                final price = _pendingPrices[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 10),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          price['product'],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 4),
                        Text('দাম: ${price['minPrice']} - ${price['maxPrice']} টাকা/${price['unit']}'),
                        SizedBox(height: 4),
                        Text('জমা দিয়েছেন: ${price['submittedBy']}'),
                        SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(
                              onPressed: () {
                                // Reject price
                              },
                              child: Text('প্রত্যাখ্যান'),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: () {
                                // Approve price
                              },
                              child: Text('অনুমোদন'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _handleAdminVoiceCommand(String command, BuildContext context) {
    if (command.contains('ব্যবহারকারী')) {
      setState(() => _selectedTab = 1);
    } else if (command.contains('দাম')) {
      setState(() => _selectedTab = 2);
    } else if (command.contains('হোম')) {
      setState(() => _selectedTab = 0);
    }
  }
}