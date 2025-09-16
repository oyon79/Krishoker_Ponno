// features/admin/screens/user_management.dart
import 'package:flutter/material.dart';

class UserManagementScreen extends StatefulWidget {
  @override
  _UserManagementScreenState createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  final List<Map<String, dynamic>> _users = [
    {
      'name': 'রবিন মিয়া',
      'email': 'robin@example.com',
      'phone': '০১৭১২৩৪৫৬৭৮',
      'role': 'এজেন্ট',
      'status': 'pending',
      'joinDate': '২০২৩-১২-১০',
    },
    {
      'name': 'সালমান খান',
      'email': 'salman@example.com',
      'phone': '০১৮১২৩৪৫৬৭৮',
      'role': 'ড্রাইভার',
      'status': 'approved',
      'joinDate': '২০২৩-১২-০৫',
    },
    {
      'name': 'জামিল আহমেদ',
      'email': 'jamil@example.com',
      'phone': '০১৯১২৩৪৫৬৭৮',
      'role': 'কৃষি বিশেষজ্ঞ',
      'status': 'pending',
      'joinDate': '২০২৩-１２-12',
    },
    {
      'name': 'করিম উদ্দিন',
      'email': 'karim@example.com',
      'phone': '০১৬১২৩৪৫৬৭৮',
      'role': 'এজেন্ট',
      'status': 'rejected',
      'joinDate': '২০২৩-１２-08',
    },
  ];

  String _filterStatus = 'all';

  @override
  Widget build(BuildContext context) {
    final filteredUsers = _filterStatus == 'all'
        ? _users
        : _users.where((user) => user['status'] == _filterStatus).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('ব্যবহারকারী ব্যবস্থাপনা'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField(
                    value: _filterStatus,
                    items: [
                      DropdownMenuItem(value: 'all', child: Text('সব')),
                      DropdownMenuItem(value: 'pending', child: Text('বিচারাধীন')),
                      DropdownMenuItem(value: 'approved', child: Text('অনুমোদিত')),
                      DropdownMenuItem(value: 'rejected', child: Text('প্রত্যাখ্যাত')),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _filterStatus = value.toString();
                      });
                    },
                    decoration: InputDecoration(
                      labelText: 'ফিল্টার',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredUsers.length,
              itemBuilder: (context, index) {
                final user = filteredUsers[index];
                return _buildUserCard(user);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
    Color statusColor;
    String statusText;

    switch (user['status']) {
      case 'approved':
        statusColor = Colors.green;
        statusText = 'অনুমোদিত';
        break;
      case 'pending':
        statusColor = Colors.orange;
        statusText = 'বিচারাধীন';
        break;
      case 'rejected':
        statusColor = Colors.red;
        statusText = 'প্রত্যাখ্যাত';
        break;
      default:
        statusColor = Colors.grey;
        statusText = 'অজানা';
    }

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  user['name'],
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Chip(
                  label: Text(
                    statusText,
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: statusColor,
                ),
              ],
            ),
            SizedBox(height: 8),
            Text('ইমেইল: ${user['email']}'),
            SizedBox(height: 4),
            Text('ফোন: ${user['phone']}'),
            SizedBox(height: 4),
            Text('ভূমিকা: ${user['role']}'),
            SizedBox(height: 4),
            Text('যোগদানের তারিখ: ${user['joinDate']}'),
            SizedBox(height: 12),
            if (user['status'] == 'pending')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _updateUserStatus(user, 'approved');
                      },
                      child: Text('অনুমোদন'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        _updateUserStatus(user, 'rejected');
                      },
                      child: Text('প্রত্যাখ্যান'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _updateUserStatus(Map<String, dynamic> user, String status) {
    setState(() {
      user['status'] = status;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('ব্যবহারকারীর অবস্থা আপডেট করা হয়েছে')),
    );
  }
}