// features/agricultural_support/screens/expert_appointment.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/strings.dart';
import '../../../core/utils/theme_provider.dart';
import '../../../core/widgets/voice_button.dart';

class ExpertAppointmentScreen extends StatefulWidget {
  @override
  _ExpertAppointmentScreenState createState() => _ExpertAppointmentScreenState();
}

class _ExpertAppointmentScreenState extends State<ExpertAppointmentScreen> {
  String _selectedExpertType = 'agronomist';
  String _selectedAppointmentType = 'in_person';
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay(hour: 9, minute: 0);

  List<Map<String, dynamic>> _experts = [
    {
      'name': 'ড. রহিমুল ইসলাম',
      'type': 'agronomist',
      'specialty': 'ফসল রোগ ব্যবস্থাপনা',
      'rating': 4.8,
      'image': 'assets/images/expert1.png',
    },
    {
      'name': 'ড. সেলিনা আক্তার',
      'type': 'agronomist',
      'specialty': 'মৃত্তিকা বিজ্ঞান',
      'rating': 4.9,
      'image': 'assets/images/expert2.png',
    },
    {
      'name': 'ড. করিম আহমেদ',
      'type': 'veterinarian',
      'specialty': 'গবাদি পশু স্বাস্থ্য',
      'rating': 4.7,
      'image': 'assets/images/expert3.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final filteredExperts = _experts.where((expert) => expert['type'] == _selectedExpertType).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('বিশেষজ্ঞ অ্যাপয়েন্টমেন্ট'),
        actions: [
          VoiceButton(
            onResult: (result) {
              _handleAppointmentVoiceCommand(result);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'বিশেষজ্ঞ নির্বাচন করুন',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ChoiceChip(
                    label: Text('কৃষি বিশেষজ্ঞ'),
                    selected: _selectedExpertType == 'agronomist',
                    onSelected: (selected) {
                      setState(() {
                        _selectedExpertType = 'agronomist';
                      });
                    },
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: ChoiceChip(
                    label: Text('প্রাণী বিশেষজ্ঞ'),
                    selected: _selectedExpertType == 'veterinarian',
                    onSelected: (selected) {
                      setState(() {
                        _selectedExpertType = 'veterinarian';
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: filteredExperts.length,
                itemBuilder: (context, index) {
                  final expert = filteredExperts[index];
                  return Card(
                    margin: EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(expert['image']),
                        radius: 25,
                      ),
                      title: Text(expert['name']),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(expert['specialty']),
                          Row(
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Text(' ${expert['rating']}'),
                            ],
                          ),
                        ],
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          _showAppointmentDialog(expert);
                        },
                        child: Text('অ্যাপয়েন্টমেন্ট'),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAppointmentDialog(Map<String, dynamic> expert) {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('${expert['name']} - অ্যাপয়েন্টমেন্ট'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('পরামর্শের ধরন:'),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile(
                            title: Text('ব্যক্তিগত'),
                            value: 'in_person',
                            groupValue: _selectedAppointmentType,
                            onChanged: (value) {
                              setState(() {
                                _selectedAppointmentType = value.toString();
                              });
                            },
                          ),
                        ),
                        Expanded(
                          child: RadioListTile(
                            title: Text('ফোন'),
                            value: 'phone',
                            groupValue: _selectedAppointmentType,
                            onChanged: (value) {
                              setState(() {
                                _selectedAppointmentType = value.toString();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile(
                            title: Text('ভিডিও কল'),
                            value: 'video',
                            groupValue: _selectedAppointmentType,
                            onChanged: (value) {
                              setState(() {
                                _selectedAppointmentType = value.toString();
                              });
                            },
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              final DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: _selectedDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(Duration(days: 30)),
                              );
                              if (pickedDate != null && pickedDate != _selectedDate) {
                                setState(() {
                                  _selectedDate = pickedDate;
                                });
                              }
                            },
                            child: Text('তারিখ নির্বাচন'),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () async {
                              final TimeOfDay? pickedTime = await showTimePicker(
                                context: context,
                                initialTime: _selectedTime,
                              );
                              if (pickedTime != null && pickedTime != _selectedTime) {
                                setState(() {
                                  _selectedTime = pickedTime;
                                });
                              }
                            },
                            child: Text('সময় নির্বাচন'),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Text(
                      'নির্বাচিত: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year} ${_selectedTime.format(context)}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('বাতিল'),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Book appointment
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('অ্যাপয়েন্টমেন্ট বুকিং সফল হয়েছে')),
                    );
                  },
                  child: Text('বুকিং করুন'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _handleAppointmentVoiceCommand(String command) {
    if (command.contains('কৃষি')) {
      setState(() => _selectedExpertType = 'agronomist');
    } else if (command.contains('প্রাণী')) {
      setState(() => _selectedExpertType = 'veterinarian');
    }
  }
}