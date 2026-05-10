import 'package:hive/hive.dart';
import '../models/transaction.dart';
import '../services/database_service.dart';
import '../utils/helpers.dart';

class TransactionService {
  final Box<Transaction> _transactionsBox = DatabaseService.getTransactionsBox();

  // Get all transactions
  List<Transaction> getAllTransactions() {
    return _transactionsBox.values.toList()
      ..sort((a, b) => b.date.compareTo(a.date)); // Latest first
  }

  // Get transactions by type
  List<Transaction> getTransactionsByType(String type) {
    return getAllTransactions()
        .where((transaction) => transaction.type == type)
        .toList();
  }

  // Get transactions by date range
  List<Transaction> getTransactionsByDateRange(DateTime start, DateTime end) {
    return getAllTransactions().where((transaction) {
      return transaction.date.isAfter(start.subtract(const Duration(days: 1))) &&
          transaction.date.isBefore(end.add(const Duration(days: 1)));
    }).toList();
  }

  // Get monthly transactions
  List<Transaction> getMonthlyTransactions(DateTime month) {
    final start = Helpers.getStartOfMonth(month);
    final end = Helpers.getEndOfMonth(month);
    return getTransactionsByDateRange(start, end);
  }

  // Get transaction by ID
  Transaction? getTransactionById(String id) {
    return _transactionsBox.get(id);
  }

  // Add transaction
  Future<void> addTransaction(Transaction transaction) async {
    await _transactionsBox.put(transaction.id, transaction);
  }

  // Update transaction
  Future<void> updateTransaction(Transaction transaction) async {
    await _transactionsBox.put(transaction.id, transaction);
  }

  // Delete transaction
  Future<void> deleteTransaction(String id) async {
    await _transactionsBox.delete(id);
  }

  // Calculate total balance
  double calculateBalance() {
    double income = 0;
    double expense = 0;

    for (var transaction in _transactionsBox.values) {
      if (transaction.type == 'Income') {
        income += transaction.amount;
      } else {
        expense += transaction.amount;
      }
    }

    return income - expense;
  }

  // Calculate monthly income
  double calculateMonthlyIncome(DateTime month) {
    return getMonthlyTransactions(month)
        .where((t) => t.type == 'Income')
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  // Calculate monthly expense
  double calculateMonthlyExpense(DateTime month) {
    return getMonthlyTransactions(month)
        .where((t) => t.type == 'Expense')
        .fold(0.0, (sum, t) => sum + t.amount);
  }
}

