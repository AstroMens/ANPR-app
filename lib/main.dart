import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/wallet_screen.dart';
// import 'screens/toll_success_screen.dart';
// You can comment this out if scan page isn't ready yet
// import 'screens/scan_plate_screen.dart';

void main() {
  runApp(const E_TollGhApp());
}

class E_TollGhApp extends StatelessWidget {
  const E_TollGhApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-TollGh',
      debugShowCheckedModeBanner: false,
      // Starting point
      initialRoute: '/',
      // All named routes go here
      routes: {
        '/': (context) => const LoginPage(),
        '/dashboard': (context) => const DashboardScreen(),
        // '/scan': (context) => const ScanPlateScreen(),
        '/wallet': (context) => const WalletScreen(),
        // '/toll-success': (context) => const TollSuccessScreen(),
      },
    );
  }
}
