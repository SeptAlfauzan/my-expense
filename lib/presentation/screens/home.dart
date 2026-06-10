import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myexpense/core/ui_state.dart';
import 'package:myexpense/presentation/viewmodels/home_viewmodel.dart';
import 'package:myexpense/presentation/widgets/expense_result.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _getExpense();
      attachSearchListener();
    });
  }

  Future<void> _getExpense() async {
    final vm = context.read<HomeViewmodel>();
    await vm.getExpense();
  }

  void attachSearchListener() {
    final vm = context.read<HomeViewmodel>();
    searchController.addListener(() {
      final value = searchController.text;
      vm.updateSearch(value);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isSuccess = context.select(
      (HomeViewmodel vm) => vm.expenseState is Success,
    );

    return Scaffold(
      appBar: AppBar(title: Text('My Expense')),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.push('/add');

          if (result == 'success') {
            _getExpense();
          }
        },
        child: Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                enabled: isSuccess,
                controller: searchController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Search the expense by the title',
                ),
              ),
              SizedBox(height: 20),
              const ExpenseResult(),
            ],
          ),
        ),
      ),
    );
  }
}
