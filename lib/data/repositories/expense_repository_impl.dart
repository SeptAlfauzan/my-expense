import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/domain/local_db.dart';
import 'package:myexpense/domain/repositories/expense_repository.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  final LocalDb localDb;
  ExpenseRepositoryImpl({required this.localDb});

  @override
  Future<void> createExpense({
    required String title,
    required String desc,
    required int amount,
    required DateTime date,
  }) async {
    final data = {
      'title': title,
      'desc': desc,
      'amount': amount,
      'date': date.toString(),
    };
    await localDb.insertData(data);
  }

  @override
  Future<void> deleteExpense(int id) async {
    await localDb.delete(id);
  }

  @override
  Future<Expense> getExpense(int id) async {
    return await localDb.getSingleData(
      mapper: (map) {
        return Expense.fromMap(map);
      },
      id: id,
    );
  }

  @override
  Future<List<Expense>> getExpenses() async {
    return await localDb.getData(
      mapper: (map) {
        return Expense.fromMap(map);
      },
    );
  }

  @override
  Future<List<Expense>> filterExpense({required String title}) async {
    return await localDb.filter(
      mapper: (map) {
        return Expense.fromMap(map);
      },
      filterKey: title,
      filterColumn: 'title',
    );
  }
}
