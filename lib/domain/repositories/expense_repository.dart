import 'package:myexpense/domain/dto/expense.dart';

abstract class ExpenseRepository {
  Future<void> createExpense({
    required String title,
    required String desc,
    required int amount,
    required DateTime date,
  });
  Future<void> deleteExpense(int id);
  Future<List<Expense>> getExpenses();
  Future<Expense> getExpense(int id);
  Future<List<Expense>> filterExpense({required String title});
}
