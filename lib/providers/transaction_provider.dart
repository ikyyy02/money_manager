import 'package:flutter/material.dart';
import '../models/transaction.dart';
import '../services/transaction_service.dart';

class TransactionProvider with ChangeNotifier {
  final TransactionService _transactionService = TransactionService();
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String _filterType = 'All'; // 'All', 'Income', 'Expense'
  DateTime? _filterDate;

  List<Transaction> get transactions {
    var filtered = _transactions;

    // Filter by type
    if (_filterType != 'All') {
      filtered = filtered.where((t) => t.type == _filterType).toList();
    }

    // Filter by date (monthly)
    if (_filterDate != null) {
      final month = _filterDate!;
      filtered = filtered.where((t) {
        return t.date.year == month.year && t.date.month == month.month;
      }).toList();
    }

    return filtered;
  }

  bool get isLoading => _isLoading;
  String get filterType => _filterType;
  DateTime? get filterDate => _filterDate;

  TransactionProvider() {
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    _isLoading = true;
    notifyListeners();

    _transactions = _transactionService.getAllTransactions();
    
    _isLoading = false;
    notifyListeners();
  }

  void setFilterType(String type) {
    _filterType = type;
    notifyListeners();
  }

  void setFilterDate(DateTime? date) {
    _filterDate = date;
    notifyListeners();
  }

  void clearFilters() {
    _filterType = 'All';
    _filterDate = null;
    notifyListeners();
  }

  Transaction? getTransactionById(String id) {
    return _transactionService.getTransactionById(id);
  }

  Future<void> addTransaction(Transaction transaction) async {
    await _transactionService.addTransaction(transaction);
    await loadTransactions();
  }

  Future<void> updateTransaction(Transaction transaction) async {
    await _transactionService.updateTransaction(transaction);
    await loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await _transactionService.deleteTransaction(id);
    await loadTransactions();
  }

  double getBalance() {
    return _transactionService.calculateBalance();
  }

  double getMonthlyIncome(DateTime month) {
    return _transactionService.calculateMonthlyIncome(month);
  }

  double getMonthlyExpense(DateTime month) {
    return _transactionService.calculateMonthlyExpense(month);
  }
}

