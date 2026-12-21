import 'dart:async';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF292019),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.spa,
              color: Color(0xFFD8B78B),
              size: 90,
            ),
            const SizedBox(height: 20),
            const Text(
              'TOKO PARFUM',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Discover Your Signature Scent',
              style: TextStyle(
                color: Color(0xFFD8B78B),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 35),
            const CircularProgressIndicator(
              color: Color(0xFFD8B78B),
            ),
          ],
        ),
      ),
    );
  }
}