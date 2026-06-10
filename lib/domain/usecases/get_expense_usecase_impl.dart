import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/domain/repositories/expense_repository.dart';
import 'package:myexpense/domain/usecases/get_expense_usecase.dart';

class GetExpenseUsecaseImpl implements GetExpenseUsecase {
  final ExpenseRepository expenseRepository;
  GetExpenseUsecaseImpl({required this.expenseRepository});

  @override
  Future<Expense> getExpense({required int id}) async {
    return await expenseRepository.getExpense(id);
  }

  @override
  Future<List<Expense>> getExpenses() async {
    return await expenseRepository.getExpenses();
  }

  @override
  Future<List<Expense>> filter({required String title}) async {
    return await expenseRepository.filterExpense(title: title);
  }
}
