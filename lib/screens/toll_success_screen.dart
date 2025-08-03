import 'package:flutter/material.dart';

class TollSuccessScreen extends StatelessWidget {
  const TollSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data from the scanner
    const String plate = 'GR-1234-22';
    const String amountDeducted = 'GHS 2.00';
    const double newBalance = 18.00;
    const String time = 'Today, 9:45 AM';

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Toll Processed'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline,
                  color: Colors.green, size: 100),
              const SizedBox(height: 24),
              const Text(
                'Toll Successfully Deducted!',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 32),
              infoTile('Plate Number', plate),
              infoTile('Amount Deducted', amountDeducted),
              infoTile('Remaining Balance', 'GHS ${newBalance.toStringAsFixed(2)}'),
              infoTile('Date & Time', time),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/dashboard');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 16),
                ),
                child: const Text('Return to Dashboard'),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTile(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('$title:', style: const TextStyle(fontSize: 16)),
          Text(value,
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
