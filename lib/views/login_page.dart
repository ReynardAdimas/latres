import 'package:flutter/material.dart';
import 'package:latres/service/auth_service.dart';
import 'package:latres/views/main_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController(); 
  final _passwordController = TextEditingController(); 
  bool _isPasswordHidden = true; 

  Future<void> _login() async {
    final username = _usernameController.text.trim(); 
    final password = _passwordController.text.trim(); 

    if(username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Username dan password wajib diisi'), 
          backgroundColor: Colors.red,
        )
      );
    } 

    final sukses = await AuthService.login(username, password); 

    if(sukses) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => MainPage()) 
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Username atau password salah'), 
          backgroundColor: Colors.red,
        )
      );
    }
  }

  @override 
  void dispose() {
    _usernameController.dispose(); 
    _passwordController.dispose(); 
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Toko WikWik', style: TextStyle(
                fontSize: 26, 
                fontWeight: FontWeight.bold
              ),), 
              const SizedBox(height: 10,), 
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  label: Text('Username')
                ),
              ), 
              const SizedBox(height: 5,), 
              TextField(
                controller: _passwordController,
                obscureText: _isPasswordHidden,
                decoration: InputDecoration(
                  label: Text('Password'), 
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _isPasswordHidden = !_isPasswordHidden;
                      });
                    }, 
                    icon: Icon(
                      _isPasswordHidden ? Icons.visibility_off : Icons.visibility
                    ),
                  ) 
                )
              ), 
              const SizedBox(height: 15,), 
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _login, 
                  child: Text('Login')
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}