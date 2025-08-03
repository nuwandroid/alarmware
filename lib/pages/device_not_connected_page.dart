import 'package:flutter/material.dart';

class DeviceNotConnectedPage extends StatelessWidget {
  const DeviceNotConnectedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center( // <-- This centers the column
          child: Column(
            mainAxisSize: MainAxisSize.min, // <-- Keeps column compact
            children: [
              const Text(
                'Device not connected',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 30.0, vertical: 15.0),
                ),
                onPressed: () {
                  Navigator.pushNamed(context, '/scan');
                },
                child: const Text(
                  'SCAN NOW',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
