import 'package:flutter/material.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/views/login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String? _username; 

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  Future<void> _loadUsername() async {
    final username = await AuthService.getUsername();
    setState(() => _username = username);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24), 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.account_circle, size: 80,), 
            const SizedBox(height: 12,), 
            Text(_username ?? '-', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),), 
            const SizedBox(height: 8,), 
            const Text('Ini adalah aplikasi toko online', textAlign: TextAlign.center,), 
            const Spacer(), 
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () async {
                  await AuthService.logout(); 
                  Navigator.pushAndRemoveUntil(
                    context, 
                    MaterialPageRoute(builder: (_) => const LoginPage()), 
                    (route) => false
                  );
                }, 
                child: const Text('Logout', style: TextStyle(color: Colors.white),)
              )
            )
          ],
        ),
      ),
    );
  }
}