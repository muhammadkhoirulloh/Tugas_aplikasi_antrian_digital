import 'package:flutter/material.dart';
import 'payment_page.dart';

class MenuPage extends StatelessWidget {
  final List<Map<String, dynamic>> menu = [
    {"nama": "Ice Cream Cone", "harga": 8000},
    {"nama": "Boba Sundae", "harga": 14000},
    {"nama": "Brown Sugar Milk Tea", "harga": 18000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu Mixue")),
      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text(menu[i]["nama"]),
            subtitle: Text("Rp ${menu[i]["harga"]}"),
            trailing: ElevatedButton(
              child: Text("Pesan"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentPage(pesanan: menu[i]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
