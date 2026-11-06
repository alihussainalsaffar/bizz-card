import 'package:flutter/material.dart';

// Change the card details here. The QR code in assets/qr.png holds the same
// contact, so regenerate it if the phone or email changes.
const String firstName = 'Ali';
const String lastName = 'Alsaffar';
const int age = 21;
const String phone = '+973 0000 0000';
const String email = 'aalsaffar@example.com';

void main() {
  runApp(const BizzCardApp());
}

class BizzCardApp extends StatelessWidget {
  const BizzCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'BizzCard',
      debugShowCheckedModeBanner: false,
      home: BizzCardPage(),
    );
  }
}

class BizzCardPage extends StatelessWidget {
  const BizzCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BizzCard'),
        backgroundColor: Colors.blueAccent,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.badge),
          ),
        ],
      ),
      // Scrolling keeps the card usable on short screens instead of overflowing.
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
              const SizedBox(height: 16),
              Image.asset('assets/qr.png', width: 120, height: 120),
              const SizedBox(height: 16),
              const Text(
                '$firstName $lastName',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const InfoRow(icon: Icons.cake, text: 'Age: $age'),
              const InfoRow(icon: Icons.email, text: email),
              const InfoRow(icon: Icons.phone, text: phone),
            ],
          ),
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 8),
          Flexible(
            child: Text(text, style: const TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}
