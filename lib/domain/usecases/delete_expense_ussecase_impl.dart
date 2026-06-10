import 'package:myexpense/domain/repositories/expense_repository.dart';
import 'package:myexpense/domain/usecases/delete_expense_usecase.dart';

class DeleteExpenseUssecaseImpl implements DeleteExpenseUsecase {
  final ExpenseRepository expenseRepository;
  DeleteExpenseUssecaseImpl({required this.expenseRepository});
  @override
  Future<void> deleteOne({required int id}) async {
    await expenseRepository.deleteExpense(id);
  }
}
