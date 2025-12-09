import 'package:flutter/material.dart';
import '../storage/local_storage.dart';

class QueuePage extends StatefulWidget {
  final String nomor;

  QueuePage({required this.nomor});

  @override
  _QueuePageState createState() => _QueuePageState();
}

class _QueuePageState extends State<QueuePage> {
  String status = "menunggu";

  Future<void> cekStatus() async {
    final queue = await LocalStorage.getQueue();

    final found =
        queue.firstWhere((e) => e["number"] == widget.nomor, orElse: () => null);

    if (found != null) {
      setState(() {
        status = found["status"];
      });
    }
  }

  @override
  void initState() {
    super.initState();
    cekStatus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nomor Antrian")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Nomor: ${widget.nomor}"),
            Text("Status: $status"),
          ],
        ),
      ),
    );
  }
}
