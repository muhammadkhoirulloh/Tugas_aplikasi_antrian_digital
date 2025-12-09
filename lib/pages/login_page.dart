import 'package:flutter/material.dart';
import '../storage/local_storage.dart';
import 'menu_page.dart';
import 'admin_dashboard.dart';
import 'register_page.dart';

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController userC = TextEditingController();
  TextEditingController passC = TextEditingController();
  String role = "pelanggan";

  Future<void> login() async {
    final users = await LocalStorage.getUsers();

    final found = users.firstWhere(
      (u) =>
          u["username"] == userC.text.trim() &&
          u["password"] == passC.text.trim() &&
          u["role"] == role,
      orElse: () => null,
    );

    if (found != null) {
      if (role == "admin") {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => AdminDashboard()));
      } else {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => MenuPage()));
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login gagal")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Mixue")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButton<String>(
              value: role,
              items: ["pelanggan", "admin"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e.toUpperCase()),
                      ))
                  .toList(),
              onChanged: (v) => setState(() => role = v!),
            ),
            TextField(controller: userC, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passC, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            SizedBox(height: 20),
            ElevatedButton(onPressed: login, child: Text("Login")),
            TextButton(
              child: Text("Belum punya akun? Register"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RegisterPage()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
