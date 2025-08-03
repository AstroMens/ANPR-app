import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('E-TollGh Dashboard'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Ebenezer 👋🏾',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Scan Plate Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, '/wallet');
                },
                icon: const Icon(Icons.account_balance_wallet),
                label: const Text('View Wallet'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ),

            const SizedBox(height: 40),
            const Text(
              'Recent Toll Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),

            // Fake data for now
            Expanded(
              child: ListView(
                children: const [
                  ListTile(
                    leading: Icon(Icons.car_repair),
                    title: Text('GR-1234-22'),
                    subtitle: Text('Paid GHS 2.00 via MoMo'),
                    trailing: Text('10:45 AM'),
                  ),
                  ListTile(
                    leading: Icon(Icons.car_repair),
                    title: Text('GT-5678-20'),
                    subtitle: Text('Paid GHS 3.00 via MoMo'),
                    trailing: Text('Yesterday'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
