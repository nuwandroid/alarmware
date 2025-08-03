import 'package:flutter/material.dart';
import 'dart:async';

class CheckingStatusPage extends StatefulWidget {
  const CheckingStatusPage({super.key});

  @override
  State<CheckingStatusPage> createState() => _CheckingStatusPageState();
}

class _CheckingStatusPageState extends State<CheckingStatusPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // Simulate 5-second check and redirect
    Future.delayed(const Duration(seconds: 5), () {
      // TODO: Replace this with actual BLE status check
      bool isConnected = false; // simulate connection check result

      if (isConnected) {
        Navigator.pushReplacementNamed(context, '/connected');
      } else {
        Navigator.pushReplacementNamed(context, '/not_connected');
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Checking the device status',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            SizedBox(
              height: 80,
              width: 80,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.red),
                strokeWidth: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
