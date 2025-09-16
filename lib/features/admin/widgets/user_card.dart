// features/admin/widgets/user_card.dart
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final String name;
  final String email;
  final String phone;
  final String role;
  final String status;
  final String joinDate;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const UserCard({
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.status,
    required this.joinDate,
    required this.onApprove,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    String statusText;

    switch (status) {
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
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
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
            Text('ইমেইল: $email'),
            SizedBox(height: 4),
            Text('ফোন: $phone'),
            SizedBox(height: 4),
            Text('ভূমিকা: $role'),
            SizedBox(height: 4),
            Text('যোগদানের তারিখ: $joinDate'),
            SizedBox(height: 12),
            if (status == 'pending')
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onApprove,
                      child: Text('অনুমোদন'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: onReject,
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
}