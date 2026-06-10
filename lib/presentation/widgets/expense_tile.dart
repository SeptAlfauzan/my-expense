import 'package:flutter/material.dart';
import 'package:myexpense/core/datetime_extension.dart';
import 'package:myexpense/domain/dto/expense.dart';

class ExpenseTile extends StatelessWidget {
  final Expense data;
  final Function(Expense) onTap;
  const ExpenseTile({super.key, required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Colors.grey, width: 1),
        borderRadius: BorderRadius.all(Radius.circular(12)),
      ),
      child: ListTile(
        onTap: () => onTap(data),
        title: Text('${data.title}\nAmount ${data.amount}'),
        subtitle: Text(data.desc),
        trailing: Text(data.date.toShortFormat()),
      ),
    );
  }
}
