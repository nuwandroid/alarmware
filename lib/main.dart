// main.dart
import 'package:flutter/material.dart';
import 'package:alarmware/pages/start_screen.dart';
import 'package:alarmware/pages/checking_status_page.dart';
import 'package:alarmware/pages/device_connected_page.dart';
import 'package:alarmware/pages/device_not_connected_page.dart';
import 'package:alarmware/pages/ble_scan_page.dart';
import 'package:alarmware/pages/main_ui_home.dart';
import 'package:alarmware/pages/main_ui_contacts_page.dart';
import 'package:alarmware/pages/main_ui_message_page.dart';
import 'package:alarmware/pages/main_ui_location_page.dart';
import 'package:alarmware/pages/how_to_setup_page.dart';

void main() {
  runApp(const AlarmWareApp());
}

class AlarmWareApp extends StatelessWidget {
  const AlarmWareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alarmware',
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.white,
      ),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const StartScreen(),
        '/checking': (context) => const CheckingStatusPage(),
        '/connected': (context) => const DeviceConnectedPage(),
        '/not_connected': (context) => const DeviceNotConnectedPage(),
        '/scan': (context) => const BleScanPage(),
        '/main': (context) => const MainUIHome(),
        '/contacts': (context) => const MainUIContactsPage(),
        '/message': (context) => const MainUIMessagePage(),
        '/location': (context) => const MainUILocationPage(),
        '/how_to': (context) => const HowToSetupPage(),
      },
    );
  }
}
