import 'package:flutter/material.dart';

class HowToSetupPage extends StatelessWidget {
  const HowToSetupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('How to setup'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            Text(
              '1. Navigate to Contacts Screen.\n'
                  'Add your Emergency contacts. Who to inform when there is an Emergency Situation.\n'
                  'Save the contacts with the country code.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              '2. Navigate to Message Screen:\n'
                  'Customize a message. Start like this and make it simple so that anyone can understand easily:\n'
                  '"I am now in an Emergency situation. Please get back to me as fast as you can."\n'
                  'and click save.',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
