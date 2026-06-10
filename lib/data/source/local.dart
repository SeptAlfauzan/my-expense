import 'package:myexpense/core/db/database_helper.dart';
import 'package:myexpense/domain/local_db.dart';

class Local implements LocalDb {
  @override
  Future<int> insertData(Map<String, dynamic> data) async {
    final db = await DatabaseHelper.instance.database;
    return await db.insert('expenses', data);
  }

  @override
  Future<List<T>> getData<T>({
    required T Function(Map<String, dynamic> map) mapper,
  }) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('expenses');

    return result.map((data) {
      return mapper(data);
    }).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await DatabaseHelper.instance.database;
    final result = await db.delete(
      'expenses',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (result != 1) throw 'Fail to delete expense';
  }

  @override
  Future<List<T>> filter<T>({
    required T Function(Map<String, dynamic> map) mapper,
    required String filterKey,
    required String filterColumn,
  }) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'expenses',
      where: '$filterColumn LIKE ?',
      whereArgs: ['%$filterKey%'],
    );

    return result.map((data) {
      return mapper(data);
    }).toList();
  }

  @override
  Future<T> getSingleData<T>({
    required T Function(Map<String, dynamic> map) mapper,
    required int id,
  }) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('expenses', where: 'id = ?', whereArgs: [id]);

    final data =
        result.map((data) {
          return mapper(data);
        }).toList();
    final selected = data.firstOrNull;
    if (selected == null) {
      throw 'Cant find data with id: $id';
    }

    return selected;
  }
}
