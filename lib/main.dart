import 'package:flutter/material.dart';
import 'package:myexpense/core/router.dart';
import 'package:myexpense/data/repositories/expense_repository_impl.dart';
import 'package:myexpense/data/source/local.dart';
import 'package:myexpense/domain/local_db.dart';
import 'package:myexpense/domain/repositories/expense_repository.dart';
import 'package:myexpense/domain/usecases/create_expense_usecase.dart';
import 'package:myexpense/domain/usecases/create_expense_usecase_impl.dart';
import 'package:myexpense/domain/usecases/delete_expense_usecase.dart';
import 'package:myexpense/domain/usecases/delete_expense_ussecase_impl.dart';
import 'package:myexpense/domain/usecases/get_expense_usecase.dart';
import 'package:myexpense/domain/usecases/get_expense_usecase_impl.dart';
import 'package:myexpense/presentation/viewmodels/detail_expense_viewmodel.dart';
import 'package:myexpense/presentation/viewmodels/expense_management_viewmodel.dart';
import 'package:myexpense/presentation/viewmodels/home_viewmodel.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyExpense());
}

class MyExpense extends StatelessWidget {
  const MyExpense({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<LocalDb>(create: (ctx) => Local()),
        Provider<ExpenseRepository>(
          create: (ctx) => ExpenseRepositoryImpl(localDb: ctx.read<LocalDb>()),
        ),
        Provider<CreateExpenseUsecase>(
          create:
              (ctx) => CreateExpenseUsecaseImpl(
                expenseRepository: ctx.read<ExpenseRepository>(),
              ),
        ),
        Provider<DeleteExpenseUsecase>(
          create:
              (ctx) => DeleteExpenseUssecaseImpl(
                expenseRepository: ctx.read<ExpenseRepository>(),
              ),
        ),
        Provider<GetExpenseUsecase>(
          create:
              (ctx) => GetExpenseUsecaseImpl(
                expenseRepository: ctx.read<ExpenseRepository>(),
              ),
        ),

        ///viewmodels
        ChangeNotifierProvider<DetailExpenseViewmodel>(
          create:
              (ctx) => DetailExpenseViewmodel(
                getExpenseUsecase: ctx.read<GetExpenseUsecase>(),
              ),
        ),
        ChangeNotifierProvider<HomeViewmodel>(
          create:
              (ctx) => HomeViewmodel(
                getExpenseUsecase: ctx.read<GetExpenseUsecase>(),
              ),
        ),
        ChangeNotifierProvider<ExpenseManagementViewmodel>(
          create:
              (ctx) => ExpenseManagementViewmodel(
                deleteExpenseUsecase: ctx.read<DeleteExpenseUsecase>(),
                createExpenseUsecase: ctx.read<CreateExpenseUsecase>(),
              ),
        ),
      ],
      child: App(),
    );
  }
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      ),
      routerConfig: router,
    );
  }
}
