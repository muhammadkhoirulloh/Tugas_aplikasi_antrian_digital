import 'package:flutter/material.dart';
import '../storage/local_storage.dart';

class RegisterPage extends StatefulWidget {
  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  TextEditingController userC = TextEditingController();
  TextEditingController passC = TextEditingController();

  Future<void> registerUser() async {
    final users = await LocalStorage.getUsers();

    // Check username duplikat
    bool exist = users.any((u) => u["username"] == userC.text.trim());

    if (exist) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Username sudah digunakan")),
      );
      return;
    }

    await LocalStorage.addUser(userC.text.trim(), passC.text.trim());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Register berhasil")),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register Pelanggan")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: userC, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passC, obscureText: true, decoration: InputDecoration(labelText: "Password")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: registerUser, child: Text("Daftar")),
          ],
        ),
      ),
    );
  }
}
