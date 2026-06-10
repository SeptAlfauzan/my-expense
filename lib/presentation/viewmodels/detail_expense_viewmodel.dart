import 'package:flutter/material.dart';
import 'package:myexpense/core/ui_state.dart';
import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/domain/usecases/get_expense_usecase.dart';

class DetailExpenseViewmodel extends ChangeNotifier {
  final GetExpenseUsecase getExpenseUsecase;
  DetailExpenseViewmodel({required this.getExpenseUsecase});

  UiState<Expense> _expenseState = Loading();
  UiState<Expense> get expenseState => _expenseState;

  Future<void> getExpenseDetail(int id) async {
    try {
      _expenseState = Loading();
      notifyListeners();
      final data = await getExpenseUsecase.getExpense(id: id);
      _expenseState = Success(data);
    } catch (e) {
      _expenseState = Fail('Fail to get expense data,\n Error: $e');
    } finally {
      notifyListeners();
    }
  }
}
