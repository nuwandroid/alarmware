import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:alarmware/utils/permissions.dart';

class BleScanPage extends StatefulWidget {
  const BleScanPage({super.key});

  @override
  State<BleScanPage> createState() => _BleScanPageState();
}

class _BleScanPageState extends State<BleScanPage> {
  List<ScanResult> scanResults = [];
  BluetoothDevice? selectedDevice;
  late StreamSubscription<List<ScanResult>> _scanSubscription;
  bool isScanning = false;

  // Known device ID to auto-connect (replace with your known device ID)
  final String knownDeviceId = "YOUR_KNOWN_DEVICE_ID_HERE";

  @override
  void initState() {
    super.initState();
    initBluetooth();
  }

  Future<void> initBluetooth() async {
    await requestPermissions();
    await startScan();
  }

  Future<void> startScan() async {
    setState(() {
      isScanning = true;
      scanResults.clear();
      selectedDevice = null;
    });

    await FlutterBluePlus.startScan(timeout: const Duration(seconds: 5));

    _scanSubscription = FlutterBluePlus.scanResults.listen((results) async {
      for (var result in results) {
        print("Scanning result: ${result.device.platformName} (${result.device.remoteId.str})");
      }

      setState(() {
        scanResults = results.where((r) => r.advertisementData.connectable).toList();
      });

      // Auto-connect to known device if found
      for (var result in results) {
        if (result.device.remoteId.str == knownDeviceId) {
          selectedDevice = result.device;
          await connectToDevice();
          break;
        }
      }
    });

    // Wait for scan to finish and update UI
    await Future.delayed(const Duration(seconds: 5));
    await stopScan();
  }

  Future<void> stopScan() async {
    if (isScanning) {
      await FlutterBluePlus.stopScan();
      await _scanSubscription.cancel();
      setState(() {
        isScanning = false;
      });
    }
  }

  Future<void> connectToDevice() async {
    if (selectedDevice == null) return;

    await stopScan();

    try {
      await selectedDevice!.connect();
      Navigator.pushReplacementNamed(context, '/connected');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Connection failed: $e')),
      );
    }
  }

  @override
  void dispose() {
    if (isScanning) stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Devices"),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: isScanning ? null : () => startScan(),
            tooltip: 'Scan again',
          ),
        ],
      ),
      body: Column(
        children: [
          if (isScanning)
            const LinearProgressIndicator(),
          Expanded(
            child: scanResults.isEmpty
                ? Center(
              child: Text(
                isScanning ? 'Scanning for devices...' : 'No devices found.',
                style: const TextStyle(fontSize: 16),
              ),
            )
                : ListView.builder(
              itemCount: scanResults.length,
              itemBuilder: (context, index) {
                final result = scanResults[index];
                final isSelected = selectedDevice?.remoteId == result.device.remoteId;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedDevice = result.device;
                    });
                  },
                  child: Card(
                    color: isSelected ? Colors.blue.shade100 : Colors.white,
                    child: ListTile(
                      title: Text(result.device.platformName.isNotEmpty
                          ? result.device.platformName
                          : result.device.remoteId.str),
                      subtitle: Text(result.device.remoteId.str),
                      trailing: const Icon(Icons.bluetooth),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: ElevatedButton(
              onPressed: selectedDevice != null && !isScanning ? connectToDevice : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text("CONNECT", style: TextStyle(color: Colors.white)),
            ),
          ),
        ],
      ),
    );
  }
}
