import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:myexpense/presentation/screens/add_expense.dart';
import 'package:myexpense/presentation/screens/detail_expense.dart';
import 'package:myexpense/presentation/screens/home.dart';

final GoRouter router = GoRouter(
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const Home();
      },
      routes: <RouteBase>[
        GoRoute(
          path: 'add',
          builder: (BuildContext context, GoRouterState state) {
            return const AddEditExpense(isEdit: false);
          },
        ),
        GoRoute(
          path: 'detail/:id',
          builder: (BuildContext context, GoRouterState state) {
            final id = state.pathParameters['id'];
            return Detail(id: int.parse(id!));
          },
        ),
      ],
    ),
  ],
);
