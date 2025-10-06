import 'package:flutter/material.dart';
import '../models/db.dart';
import '../models/medicine.dart';
import 'add_medicine.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Medicine> meds = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    meds = await DBProvider.db.getAll();
    setState((){});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('منبه الدواء'),
        actions: [
          IconButton(icon: Icon(Icons.add), onPressed: () async {
            final res = await Navigator.push(context, MaterialPageRoute(builder: (_) => AddMedicine()));
            if (res == true) load();
          })
        ],
      ),
      body: meds.isEmpty ? Center(child: Text('ما في أي أدوية بعد')) : ListView.builder(
        itemCount: meds.length,
        itemBuilder: (ctx, i) {
          final m = meds[i];
          return ListTile(
            leading: Image.asset('assets/icons/icon.png', width:40,height:40),
            title: Text(m.name),
            subtitle: Text(m.times.join(' - ')),
            trailing: IconButton(icon: Icon(Icons.delete), onPressed: () async {
              await DBProvider.db.delete(m.id!);
              load();
            }),
          );
        },
      ),
    );
  }
}