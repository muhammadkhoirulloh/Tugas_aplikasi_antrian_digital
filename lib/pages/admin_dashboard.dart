import 'package:flutter/material.dart';
import '../storage/local_storage.dart';

class AdminDashboard extends StatefulWidget {
  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  List<dynamic> queue = [];

  Future<void> loadQueue() async {
    queue = await LocalStorage.getQueue();
    setState(() {});
  }

  Future<void> updateStatus(int index) async {
    await LocalStorage.updateQueueStatus(queue[index]["number"], "selesai");
    loadQueue();
  }

  @override
  void initState() {
    super.initState();
    loadQueue();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Dashboard")),
      body: ListView.builder(
        itemCount: queue.length,
        itemBuilder: (context, i) {
          return ListTile(
            title: Text("${queue[i]["number"]} - ${queue[i]["orderName"]}"),
            subtitle: Text("Status: ${queue[i]["status"]}"),
            trailing: ElevatedButton(
              onPressed: () => updateStatus(i),
              child: Text("Proses"),
            ),
          );
        },
      ),
    );
  }
}
