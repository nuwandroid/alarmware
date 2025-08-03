import 'package:flutter/material.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/main');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/contacts');
        break;
      case 2:
        Navigator.pushReplacementNamed(context, '/message');
        break;
      case 3:
        Navigator.pushReplacementNamed(context, '/location');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 6,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(4, (index) {
          IconData iconData;
          switch (index) {
            case 0:
              iconData = Icons.home;
              break;
            case 1:
              iconData = Icons.contacts;
              break;
            case 2:
              iconData = Icons.message;
              break;
            case 3:
              iconData = Icons.gps_fixed;
              break;
            default:
              iconData = Icons.help;
          }

          return IconButton(
            onPressed: () => _onTap(context, index),
            icon: Icon(
              iconData,
              color: currentIndex == index ? Colors.red : Colors.black,
            ),
          );
        }),
      ),
    );
  }
}
