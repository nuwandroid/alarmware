import 'package:flutter/material.dart';
import 'package:alarmware/widgets/bottom_nav_bar.dart';

class MainUILocationPage extends StatefulWidget {
  const MainUILocationPage({super.key});

  @override
  State<MainUILocationPage> createState() => _MainUILocationPageState();
}

class _MainUILocationPageState extends State<MainUILocationPage> {
  String gpsCoordinates = "37.4219983, -122.084"; // Placeholder coordinates

  // TODO: Later add real GPS fetching logic using geolocator or location package.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Live Location',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            Expanded(
              child: Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[200],
                  ),
                  width: double.infinity,
                  height: 300,
                  child: Center(
                    child: Text(
                      gpsCoordinates,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const BottomNavBar(currentIndex: 3),
          ],
        ),
      ),
    );
  }
}
