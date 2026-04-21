import 'package:flutter/material.dart';
import '../../controller/expense_controller.dart';
import '../../data/models/expense.dart';
import 'expense_form_screen.dart';

class ExpenseScreen extends StatefulWidget {
  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final controller = ExpenseController();

  List<Expense> expenses = [];
  double total = 0;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    expenses = await controller.getExpenses();
    total = await controller.getTotal();
    setState(() {});
  }

  void goToForm([Expense? e]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ExpenseFormScreen(expense: e)),
    );
    load();
  }

  void delete(int id) async {
    await controller.delete(id);
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quản lý chi tiêu')),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(16),
            child: Text(
              'Tổng tiền: $total',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (_, i) {
                final e = expenses[i];
                return Card(
                  child: ListTile(
                    title: Text('${e.amount} - ${e.categoryName}'),
                    subtitle: Text(e.note),
                    onTap: () => goToForm(e),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => delete(e.id!),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => goToForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}