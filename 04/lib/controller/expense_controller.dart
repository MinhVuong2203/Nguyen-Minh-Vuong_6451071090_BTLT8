import '../data/models/expense.dart';
import '../data/repository/expense_repository.dart';

class ExpenseController {
  final repo = ExpenseRepository();

  Future<List<Expense>> getExpenses() => repo.getAll();

  Future<void> add(Expense e) => repo.insert(e);

  Future<void> update(Expense e) => repo.update(e);

  Future<void> delete(int id) => repo.delete(id);

  Future<double> getTotal() => repo.getTotal();
}