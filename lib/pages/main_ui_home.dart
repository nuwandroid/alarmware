import 'package:flutter/material.dart';
import 'package:alarmware/widgets/bottom_nav_bar.dart';

class MainUIHome extends StatelessWidget {
  const MainUIHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Replace with actual battery reading
    final int batteryPercentage = 85;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Alarmware device connected',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '$batteryPercentage%',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // Replaced power icon with alarmware.png
            SizedBox(
              width: 180,
              height: 180,
              child: Image.asset('assets/images/alarmware.png'),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/how_to');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 12),
              ),
              child: const Text(
                'How to setup',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
            const Spacer(),
            const BottomNavBar(currentIndex: 0),
          ],
        ),
      ),
    );
  }
}
