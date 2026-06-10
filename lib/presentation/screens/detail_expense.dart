import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myexpense/core/datetime_extension.dart';
import 'package:myexpense/core/ui_state.dart';
import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/presentation/viewmodels/detail_expense_viewmodel.dart';
import 'package:myexpense/presentation/viewmodels/expense_management_viewmodel.dart';
import 'package:provider/provider.dart';

class Detail extends StatefulWidget {
  final int id;
  const Detail({super.key, required this.id});

  @override
  State<Detail> createState() => _DetailState();
}

class _DetailState extends State<Detail> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      getExpense(widget.id);
    });
  }

  Future<void> getExpense(int id) async {
    final vm = context.read<DetailExpenseViewmodel>();
    await vm.getExpenseDetail(id);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DetailExpenseViewmodel>();
    final labelStyle = TextStyle(color: Colors.grey);
    final textStyle = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);
    final expenseMngVm = context.read<ExpenseManagementViewmodel>();

    return Scaffold(
      appBar: AppBar(title: Text('Detail Expense')),
      body: SafeArea(
        child: switch (state.expenseState) {
          Success<Expense>(data: final data) => Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Title', style: labelStyle),
                Text(data.title, style: textStyle),
                SizedBox(height: 12),
                Text('Description', style: labelStyle),
                Text(data.desc, style: textStyle),
                SizedBox(height: 12),
                Text('Amount', style: labelStyle),
                Text(data.amount.toString(), style: textStyle),
                SizedBox(height: 12),
                Text('Date Created', style: labelStyle),
                Text(data.date.toShortFormat(), style: textStyle),
                SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      await expenseMngVm.deleteExpense(
                        id: widget.id,
                        onFail: (message) {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text(message)));
                        },
                        onSuccess: () {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Success delete expense data!'),
                            ),
                          );
                          context.pop('success');
                        },
                      );
                    },
                    child: Text('Delete Expense'),
                  ),
                ),
              ],
            ),
          ),
          Fail<Expense>(message: final message) => Text(message),
          Loading<Expense>() => Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }
}
