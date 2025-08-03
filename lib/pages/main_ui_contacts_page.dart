import 'package:flutter/material.dart';
import 'package:alarmware/widgets/bottom_nav_bar.dart';

import '../widgets/bottom_nav_bar.dart';

class MainUIContactsPage extends StatefulWidget {
  const MainUIContactsPage({super.key});

  @override
  State<MainUIContactsPage> createState() => _MainUIContactsPageState();
}

class _MainUIContactsPageState extends State<MainUIContactsPage> {
  final List<Map<String, dynamic>> contacts = List.generate(4, (index) {
    return {'code': '+1', 'number': '', 'editing': true};
  });

  final List<String> countryCodes = ['+1', '+44', '+91', '+61', '+81'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Add 4 contacts',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: 4,
                itemBuilder: (context, index) {
                  var contact = contacts[index];
                  return Card(
                    margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              DropdownButton<String>(
                                value: contact['code'],
                                items: countryCodes
                                    .map((code) => DropdownMenuItem(
                                  value: code,
                                  child: Text(code),
                                ))
                                    .toList(),
                                onChanged: (val) {
                                  setState(() {
                                    contact['code'] = val;
                                  });
                                },
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextField(
                                  enabled: contact['editing'],
                                  keyboardType: TextInputType.phone,
                                  decoration: const InputDecoration(
                                    hintText: 'Enter phone number',
                                  ),
                                  onChanged: (val) {
                                    contact['number'] = val;
                                  },
                                  controller: TextEditingController(
                                    text: contact['number'],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    contact['editing'] = true;
                                  });
                                },
                                icon: const Icon(Icons.edit),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    contact['editing'] = false;
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Contact saved.'),
                                    ),
                                  );
                                },
                                icon: const Icon(Icons.save),
                              ),
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    contact['number'] = '';
                                  });
                                },
                                icon: const Icon(Icons.delete),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const BottomNavBar(currentIndex: 1),
          ],
        ),
      ),
    );
  }
}
