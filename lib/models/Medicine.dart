// Medicine Model
class Medicine {
  final String name;
  final String type;
  final int dose;
  final int amount;
  final String fromDate;
  final String toDate;
  final bool alarm;
  final String time;

  Medicine(
      {required this.name,
      required this.type,
      required this.dose,
      required this.amount,
      required this.fromDate,
      required this.toDate,
      required this.alarm,
      required this.time});

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      name: map['name'],
      type: map['type'],
      amount: map['amount'],
      fromDate: map['from_date'] ?? "",
      toDate: map['to_date'] ?? "",
      alarm: map['alarm'] ?? false,
      time: map['time'] ?? "",
      dose: map['dose'] ?? 0,
    );
  }
}
