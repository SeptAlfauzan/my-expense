import 'package:flutter/foundation.dart';
import 'package:myexpense/domain/usecases/create_expense_usecase.dart';
import 'package:myexpense/domain/usecases/delete_expense_usecase.dart';

class ExpenseManagementViewmodel extends ChangeNotifier {
  final DeleteExpenseUsecase deleteExpenseUsecase;
  final CreateExpenseUsecase createExpenseUsecase;

  ExpenseManagementViewmodel({
    required this.deleteExpenseUsecase,
    required this.createExpenseUsecase,
  });

  Future<void> createNewExpense({
    required String title,
    required String desc,
    required int amount,
    required DateTime date,
    required Function(String) onFail,
    required Function onSuccess,
  }) async {
    try {
      await createExpenseUsecase.createExpense(
        title: title,
        desc: desc,
        date: date,
        amount: amount,
      );
      onSuccess();
    } catch (e) {
      onFail('Fail creating expense.\nError: ${e.toString()}');
    }
  }

  Future<void> deleteExpense({
    required int id,
    required Function(String) onFail,
    required Function onSuccess,
  }) async {
    try {
      await deleteExpenseUsecase.deleteOne(id: id);
      onSuccess();
    } catch (e) {
      onFail('Unable to delete the expense, Error: $e');
    }
  }
}
