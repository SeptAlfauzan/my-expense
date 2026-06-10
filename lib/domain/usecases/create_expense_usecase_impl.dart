import 'package:myexpense/domain/repositories/expense_repository.dart';
import 'package:myexpense/domain/usecases/create_expense_usecase.dart';

class CreateExpenseUsecaseImpl implements CreateExpenseUsecase {
  final ExpenseRepository expenseRepository;
  CreateExpenseUsecaseImpl({required this.expenseRepository});

  @override
  Future<void> createExpense({
    required String title,
    required String desc,
    required DateTime date,
    required int amount,
  }) async {
    await expenseRepository.createExpense(
      title: title,
      desc: desc,
      amount: amount,
      date: date,
    );
  }
}
