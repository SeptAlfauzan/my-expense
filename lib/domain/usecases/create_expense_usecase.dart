abstract class CreateExpenseUsecase {
  Future<void> createExpense({
    required String title,
    required String desc,
    required DateTime date,
    required int amount,
  });
}
