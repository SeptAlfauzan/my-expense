import 'dart:async';

import 'package:flutter/material.dart';
import 'package:myexpense/core/ui_state.dart';
import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/domain/usecases/get_expense_usecase.dart';

class HomeViewmodel extends ChangeNotifier {
  final GetExpenseUsecase getExpenseUsecase;
  HomeViewmodel({required this.getExpenseUsecase});

  UiState<List<Expense>> _expenseState = Loading();
  UiState<List<Expense>> get expenseState => _expenseState;
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }

  Future<void> updateSearch(String value) async {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      try {
        _expenseState = Loading();
        notifyListeners();

        final data = await getExpenseUsecase.filter(title: value);
        _expenseState = Success(data);
      } catch (e) {
        _expenseState = Fail('Unable to search $value, Error: $e');
      } finally {
        notifyListeners();
      }
    });
  }

  Future<void> getExpense() async {
    try {
      _expenseState = Loading();
      notifyListeners();

      final data = await getExpenseUsecase.getExpenses();
      _expenseState = Success(data);
    } catch (e) {
      _expenseState = Fail('Fail to get Expense data. Error: $e');
    } finally {
      notifyListeners();
    }
  }
}
