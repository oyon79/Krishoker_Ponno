// features/agricultural_support/screens/chat_expert.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class ChatWithExpertScreen extends StatefulWidget {
  final Map<String, dynamic> expert;

  const ChatWithExpertScreen({required this.expert});

  @override
  _ChatWithExpertScreenState createState() => _ChatWithExpertScreenState();
}

class _ChatWithExpertScreenState extends State<ChatWithExpertScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {
      'text': 'Hello, how can I help you with your crops today?',
      'isMe': false,
      'time': '10:00 AM',
    },
    {
      'text': 'My tomato plants have yellow leaves. What should I do?',
      'isMe': true,
      'time': '10:02 AM',
    },
    {
      'text': 'Yellow leaves could indicate nutrient deficiency or overwatering. Can you send a photo?',
      'isMe': false,
      'time': '10:05 AM',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.expert['name']),
            Text(
              widget.expert['specialty'],
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.call),
            onPressed: () {
              // Initiate call
            },
          ),
          IconButton(
            icon: Icon(Icons.videocam),
            onPressed: () {
              // Initiate video call
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              reverse: true,
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                return _buildMessageBubble(message);
              },
            ),
          ),
          _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    return Align(
      alignment: message['isMe'] ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message['isMe'] ? Colors.blue[100] : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(message['text']),
            SizedBox(height: 4),
            Text(
              message['time'],
              style: TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _messageController,
              decoration: InputDecoration(
                hintText: 'বার্তা লিখুন...',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(width: 8),
          VoiceButton(
            onResult: (result) {
              setState(() {
                _messageController.text = result;
              });
            },
          ),
          SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.send),
            onPressed: () {
              if (_messageController.text.isNotEmpty) {
                setState(() {
                  _messages.insert(0, {
                    'text': _messageController.text,
                    'isMe': true,
                    'time': 'Now',
                  });
                  _messageController.clear();
                });
              }
            },
          ),
        ],
      ),
    );
  }
}