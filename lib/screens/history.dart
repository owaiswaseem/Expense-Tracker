import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    final expenses = Provider.of<ExpenseProvider>(context).expenses;

    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: expenses.isEmpty
          ? const Center(child: Text('No history yet'))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, i) {
                final e = expenses[i];
                return Card(
                  child: ListTile(
                    title: Text(e.title),
                    subtitle: Text(
                        '${e.category} • ${e.date.toLocal().toString().split(' ')[0]}'),
                    trailing:
                        Text('Rs ${e.amount.toStringAsFixed(2)}'),
                  ),
                );
              },
            ),
    );
  }
}
