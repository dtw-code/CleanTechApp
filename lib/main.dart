import 'package:flutter/material.dart';

// TODO: Later we will import your 3 apps’ files here
import 'compost_app.dart';
import 'ecommerce_app.dart';
import 'waste_report_app.dart';

void main() {
  runApp(const SuperApp());
}

class SuperApp extends StatelessWidget {
  const SuperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Green Super App',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Colors.lightGreen[50],
        fontFamily: 'Roboto',
        textTheme: TextTheme(
          headlineSmall: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.green[800],
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            color: Colors.green[700],
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green[600],
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          ),
        ),
      ),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Green Super App',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.green[700],
        centerTitle: true,
        elevation: 4,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Choose a Feature",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 40),
            // 1. Waste Management / Compost Learning
            FeatureCard(
              icon: Icons.eco_outlined,
              title: "Learn Waste Management",
              onTap: () {
                // TODO: Link compost project here
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CompostApp()),
                );
                // Navigator.push(context, MaterialPageRoute(builder: (context) => const CompostApp()));
              },
            ),
            const SizedBox(height: 20),
            // 2. Eco-friendly E-commerce
            FeatureCard(
              icon: Icons.shopping_bag_outlined,
              title: "Eco-friendly Store",
              onTap: () {
                // TODO: Link e-commerce project here
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const GreenShopApp()),
                );
                // Navigator.push(context, MaterialPageRoute(builder: (context) => const EcommerceApp()));
              },
            ),
            const SizedBox(height: 20),
            // 3. Waste Reporting
            FeatureCard(
              icon: Icons.report_problem_outlined,
              title: "Report Illegal Waste",
              onTap: () {
                // TODO: Link waste reporting project here
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const WasteReportApp()),
                );
                // Navigator.push(context, MaterialPageRoute(builder: (context) => const WasteReportApp()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 28.0, horizontal: 20.0),
          child: Row(
            children: [
              Icon(icon, size: 36, color: Colors.green[700]),
              const SizedBox(width: 20),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 20, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
