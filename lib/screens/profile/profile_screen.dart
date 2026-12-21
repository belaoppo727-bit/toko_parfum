import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pengguna'),
        backgroundColor: const Color(0xFF292019),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE8D7C3),
              child: Icon(
                Icons.person,
                size: 65,
                color: Color(0xFF8B684A),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Pengguna Toko Parfum',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'pengguna@email.com',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 35),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.person_outline),
              title: Text('Nama Pengguna'),
              subtitle: Text('Pengguna Toko Parfum'),
            ),
            const ListTile(
              leading: Icon(Icons.email_outlined),
              title: Text('Email'),
              subtitle: Text('pengguna@email.com'),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/login',
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout),
                label: const Text('LOGOUT'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF8B684A),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}