import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myexpense/core/ui_state.dart';
import 'package:myexpense/domain/dto/expense.dart';
import 'package:myexpense/presentation/viewmodels/home_viewmodel.dart';
import 'package:myexpense/presentation/widgets/empty_state.dart';
import 'package:myexpense/presentation/widgets/expense_tile.dart';
import 'package:provider/provider.dart';

class ExpenseResult extends StatelessWidget {
  const ExpenseResult({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HomeViewmodel>().expenseState;
    final vm = context.read<HomeViewmodel>();

    return switch (state) {
      Success<List<Expense>>(data: final dto) => Expanded(
        child: Visibility(
          visible: dto.isEmpty,
          replacement: ListView.separated(
            shrinkWrap: true,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemCount: dto.length,
            itemBuilder: (ctx, index) {
              final data = dto[index];
              return ExpenseTile(
                data: data,
                onTap: (data) async {
                  final result = await context.push('/detail/${data.id}');
                  if (result == 'success') {
                    await vm.getExpense();
                  }
                },
              );
            },
          ),
          child: const EmptyState(),
        ),
      ),
      Fail<List<Expense>>(message: final message) => Text(message),
      Loading<List<Expense>>() => const Center(
        child: CircularProgressIndicator(),
      ),
    };
  }
}
