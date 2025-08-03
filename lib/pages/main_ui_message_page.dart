import 'package:flutter/material.dart';
import 'package:alarmware/widgets/bottom_nav_bar.dart';

class MainUIMessagePage extends StatefulWidget {
  const MainUIMessagePage({super.key});

  @override
  State<MainUIMessagePage> createState() => _MainUIMessagePageState();
}

class _MainUIMessagePageState extends State<MainUIMessagePage> {
  final TextEditingController _controller = TextEditingController();
  bool _isEditing = true;

  String? gpsLocation = "My current location is 37.4219983, -122.084"; // mock

  void _saveMessage() {
    setState(() {
      _isEditing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Message saved')),
    );
  }

  void _editMessage() {
    setState(() {
      _isEditing = true;
    });
  }

  void _sendTestMessage() {
    String message = _controller.text.trim();
    if (message.isNotEmpty) {
      String fullMessage = "$message\n$gpsLocation";
      // TODO: Replace this with actual SMS sending logic
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Test message sent:\n$fullMessage')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _controller.text =
    "I am now in an emergency situation. Please get back to me as fast as you can.";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Test your Emergency message!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                maxLines: 6,
                enabled: _isEditing,
                controller: _controller,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter your emergency message',
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: _editMessage,
                ),
                IconButton(
                  icon: const Icon(Icons.save),
                  onPressed: _saveMessage,
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _sendTestMessage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(
                    vertical: 14.0, horizontal: 40.0),
              ),
              child: const Text(
                'TEST',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const Spacer(),
            const BottomNavBar(currentIndex: 2),
          ],
        ),
      ),
    );
  }
}
