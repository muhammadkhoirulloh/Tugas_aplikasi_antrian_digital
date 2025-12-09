import 'package:flutter/material.dart';
import '../storage/local_storage.dart';
import 'queue_page.dart';

class PaymentPage extends StatelessWidget {
  final Map<String, dynamic> pesanan;

  PaymentPage({required this.pesanan});

  Future<void> simpanAntrian(BuildContext context) async {
    final nomor = "A-${DateTime.now().millisecondsSinceEpoch % 1000}";

    await LocalStorage.addQueue({
      "name": "Pelanggan",
      "orderName": pesanan["nama"],
      "number": nomor,
      "status": "menunggu"
    });

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => QueuePage(nomor: nomor)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pembayaran")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Pesanan: ${pesanan["nama"]}"),
            Text("Harga: ${pesanan["harga"]}"),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Bayar"),
              onPressed: () => simpanAntrian(context),
            )
          ],
        ),
      ),
    );
  }
}
