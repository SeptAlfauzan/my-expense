import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final text = 'No data to show.';
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [Icon(Icons.data_array), Text(text)],
      ),
    );
  }
}
