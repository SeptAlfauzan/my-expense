import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myexpense/presentation/viewmodels/expense_management_viewmodel.dart';
import 'package:myexpense/presentation/widgets/datepicker.dart';
import 'package:provider/provider.dart';

class AddEditExpense extends StatefulWidget {
  final bool isEdit;
  final int? expenseId;
  const AddEditExpense({super.key, this.isEdit = false, this.expenseId});

  @override
  State<AddEditExpense> createState() => _AddEditExpenseState();
}

class _AddEditExpenseState extends State<AddEditExpense> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  DateTime? selectedDate;

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    descController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.read<ExpenseManagementViewmodel>();
    return Scaffold(
      appBar: AppBar(title: Text('Add Expense')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 20,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter the title',
                  label: Text('Title'),
                ),
              ),
              TextField(
                controller: descController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter the description',
                  label: Text('Description'),
                ),
              ),
              TextField(
                controller: amountController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter the amount',
                  label: Text('Amount'),
                ),
              ),
              DatePicker(
                onChange: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    try {
                      if (titleController.text.trim() == "") {
                        throw 'Title cant be empty!';
                      }
                      if (descController.text.trim() == "") {
                        throw 'Description cant be empty!';
                      }
                      if (amountController.text.trim() == "") {
                        throw 'Amount cant be empty!';
                      }
                      if (int.tryParse(amountController.text.trim()) == null) {
                        throw 'Amount must be number!';
                      }
                      if (selectedDate == null) {
                        throw 'Selected date cant be empty!';
                      }

                      vm.createNewExpense(
                        title: titleController.text,
                        desc: descController.text,
                        amount: int.parse(amountController.text),
                        date: selectedDate!,
                        onFail: (err) {},
                        onSuccess: () {
                          ScaffoldMessenger.of(context).clearSnackBars();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Success create new expense data'),
                            ),
                          );
                          context.pop('success');
                        },
                      );
                    } catch (e) {
                      ScaffoldMessenger.of(context).clearSnackBars();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Fail to create expense,\nError: $e'),
                        ),
                      );
                    }
                  },
                  child: Text('Add Expense'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
