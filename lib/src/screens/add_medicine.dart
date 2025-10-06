import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/medicine.dart';
import '../models/db.dart';
import '../notifications/notifications.dart';
import 'package:timezone/timezone.dart' as tz;

class AddMedicine extends StatefulWidget {
  @override
  State<AddMedicine> createState() => _AddMedicineState();
}

class _AddMedicineState extends State<AddMedicine> {
  final _nameCtrl = TextEditingController();
  List<TimeOfDay> times = [TimeOfDay.now()];
  bool daily = true;
  List<bool> pickedDays = List.generate(7, (_) => false);
  String? ringtone;
  final NotificationService _notif = NotificationService();

  Future<void> pickTime(int index) async {
    final t = await showTimePicker(context: context, initialTime: times[index]);
    if (t != null) setState(()=> times[index] = t);
  }

  void addTimeField() {
    setState(()=> times.add(TimeOfDay.now()));
  }

  void removeTimeField(int i) {
    setState(()=> times.removeAt(i));
  }

  void save() async {
    final name = _nameCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('اكتب اسم الدواء')));
      return;
    }
    final timesStr = times.map((t)=> t.format(context)).toList();
    final days = pickedDays.asMap().entries.where((e)=>e.value).map((e)=>e.key+1).toList();
    final med = Medicine(name: name, times: timesStr, days: daily ? [] : days, ringtone: ringtone);
    final id = await DBProvider.db.insertMedicine(med);

    // schedule notifications for each time (simple daily schedule)
    for (var i=0;i<times.length;i++){
      final tod = times[i];
      final now = tz.TZDateTime.now(tz.local);
      var scheduled = tz.TZDateTime(tz.local, now.year, now.month, now.day, tod.hour, tod.minute);
      if (scheduled.isBefore(now)) scheduled = scheduled.add(Duration(days:1));
      await _notif.scheduleDaily(id*10 + i, name, scheduled, null, payload: name);
    }

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إضافة دواء'),
      ),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView(
          children: [
            TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'اسم الدواء')),
            SizedBox(height: 12),
            Text('مواعيد:'),
            ...times.asMap().entries.map((e) {
              final idx = e.key;
              final t = e.value;
              return Row(
                children: [
                  Expanded(child: Text(t.format(context))),
                  IconButton(icon: Icon(Icons.access_time), onPressed: ()=> pickTime(idx)),
                  if (idx>0) IconButton(icon: Icon(Icons.delete), onPressed: ()=> removeTimeField(idx))
                ],
              );
            }).toList(),
            TextButton.icon(onPressed: addTimeField, icon: Icon(Icons.add), label: Text('إضافة ميعاد')),
            SizedBox(height: 12),
            SwitchListTile(
              title: Text('يتكرر يوميًا'),
              value: daily,
              onChanged: (v)=> setState(()=> daily = v),
            ),
            if (!daily)
              Wrap(
                children: List.generate(7, (i) {
                  final names = ['الإثنين','الثلاثاء','الأربعاء','الخميس','الجمعة','السبت','الأحد'];
                  return Padding(
                    padding: EdgeInsets.all(4),
                    child: FilterChip(
                      label: Text(names[i]),
                      selected: pickedDays[i],
                      onSelected: (s)=> setState(()=> pickedDays[i]=s),
                    ),
                  );
                }),
              ),
            SizedBox(height: 12),
            TextButton.icon(onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Picker not implemented in sample')));
            }, icon: Icon(Icons.music_note), label: Text('اختيار نغمة')),
            SizedBox(height: 20),
            ElevatedButton(onPressed: save, child: Text('حفظ')),
          ],
        ),
      ),
    );
  }
}