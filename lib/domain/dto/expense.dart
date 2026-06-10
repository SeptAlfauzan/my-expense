class Expense {
  final int id;
  final String title;
  final DateTime date;
  final String desc;
  final int amount;
  Expense({
    required this.id,
    required this.title,
    required this.date,
    required this.desc,
    required this.amount,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'desc': desc,
      'amount': amount,
      'date': date.toString(),
    };
  }

  static Expense fromMap(Map<String, dynamic> map) {
    return Expense(
      id: map['id'],
      title: map['title'],
      date: DateTime.parse(map['date']),
      desc: map['desc'],
      amount: (double.tryParse(map['amount'].toString()) ?? 0).toInt(),
    );
  }
}
