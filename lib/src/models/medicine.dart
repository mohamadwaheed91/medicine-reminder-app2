class Medicine {
  int? id;
  String name;
  List<String> times; // times as HH:mm strings
  List<int> days; // 1=Mon .. 7=Sun or empty for daily
  String? ringtone; // uri or identifier

  Medicine({this.id, required this.name, required this.times, required this.days, this.ringtone});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'times': times.join(','),
      'days': days.join(','),
      'ringtone': ringtone ?? ''
    };
  }

  factory Medicine.fromMap(Map<String, dynamic> m) {
    return Medicine(
      id: m['id'],
      name: m['name'],
      times: m['times'] != null && m['times'] != '' ? (m['times'] as String).split(',') : [],
      days: m['days'] != null && m['days'] != '' ? (m['days'] as String).split(',').where((s)=>s!='').map((s)=>int.parse(s)).toList() : [],
      ringtone: m['ringtone'],
    );
  }
}