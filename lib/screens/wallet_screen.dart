import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final double balance = 20.00; // Mocked balance

    final List<Map<String, dynamic>> transactions = [
      {'plate': 'GR-1234-22', 'amount': '-GHS 2.00', 'time': 'Today, 9:43 AM'},
      {
        'plate': 'GT-5678-20',
        'amount': '-GHS 3.00',
        'time': 'Yesterday, 5:12 PM',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Wallet'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Current Balance', style: TextStyle(fontSize: 20)),
            const SizedBox(height: 10),
            Text(
              'GHS ${balance.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: transactions.length,
                itemBuilder: (context, index) {
                  final tx = transactions[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.car_rental,
                        color: Colors.black,
                      ),
                      title: Text(tx['plate']),
                      subtitle: Text(tx['time']),
                      trailing: Text(
                        tx['amount'],
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                // Just a dummy button for now
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Top-up coming soon...')),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: const Text('Top Up Wallet'),
            ),
          ],
        ),
      ),
    );
  }
}
