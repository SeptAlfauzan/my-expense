import 'package:myexpense/domain/dto/expense.dart';

abstract class GetExpenseUsecase {
  Future<List<Expense>> getExpenses();
  Future<Expense> getExpense({required int id});
  Future<List<Expense>> filter({required String title});
}
