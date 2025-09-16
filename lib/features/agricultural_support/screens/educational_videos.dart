// features/agricultural_support/screens/educational_videos.dart
import 'package:flutter/material.dart';

class EducationalVideosScreen extends StatelessWidget {
  final List<Map<String, dynamic>> videos = [
    {
      'title': 'টমেটো চাষ পদ্ধতি',
      'duration': '10:30',
      'views': '1.2K',
      'thumbnail': 'assets/images/tomato_video_thumb.png',
      'expert': 'ড. রহিমুল ইসলাম',
    },
    {
      'title': 'আলুর রোগ ব্যবস্থাপনা',
      'duration': '15:45',
      'views': '2.4K',
      'thumbnail': 'assets/images/potato_video_thumb.png',
      'expert': 'ড. সেলিনা আক্তার',
    },
    {
      'title': 'জৈব কৃষি পদ্ধতি',
      'duration': '20:15',
      'views': '3.1K',
      'thumbnail': 'assets/images/organic_video_thumb.png',
      'expert': 'ড. করিম আহমেদ',
    },
    {
      'title': 'সেচ ব্যবস্থাপনা',
      'duration': '12:20',
      'views': '1.8K',
      'thumbnail': 'assets/images/irrigation_video_thumb.png',
      'expert': 'ড. রহিমুল ইসলাম',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('শিক্ষামূলক ভিডিও'),
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.8,
        ),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
          return _buildVideoCard(video);
        },
      ),
    );
  }

  Widget _buildVideoCard(Map<String, dynamic> video) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 120,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(4),
                topRight: Radius.circular(4),
              ),
            ),
            child: Center(
              child: Icon(Icons.play_circle_fill, size: 50, color: Colors.white),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  video['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Text(
                  video['expert'],
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      video['duration'],
                      style: TextStyle(fontSize: 12),
                    ),
                    Spacer(),
                    Text(
                      '${video['views']} views',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}