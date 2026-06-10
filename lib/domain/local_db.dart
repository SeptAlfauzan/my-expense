import 'dart:core';

abstract class LocalDb {
  Future<List<T>> getData<T>({
    required T Function(Map<String, dynamic> map) mapper,
  });
  Future<T> getSingleData<T>({
    required T Function(Map<String, dynamic> map) mapper,
    required int id,
  });
  Future<int> insertData(Map<String, dynamic> data);
  Future<void> delete(int id);
  Future<List<T>> filter<T>({
    required T Function(Map<String, dynamic> map) mapper,
    required String filterKey,
    required String filterColumn,
  });
}
