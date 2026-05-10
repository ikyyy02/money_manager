import 'package:hive_flutter/hive_flutter.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';

class DatabaseService {
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapters
    Hive.registerAdapter(CategoryAdapter());
    Hive.registerAdapter(TransactionAdapter());
    
    // Open boxes
    await Hive.openBox<Category>(categoriesBoxName);
    await Hive.openBox<Transaction>(transactionsBoxName);
    
    // Seed default categories if needed
    await _seedDefaultCategories();
  }

  static Future<void> _seedDefaultCategories() async {
    final categoriesBox = Hive.box<Category>(categoriesBoxName);
    
    // Check if already seeded
    if (categoriesBox.isNotEmpty) return;
    
    // Add default expense categories
    for (var categoryData in defaultExpenseCategories) {
      final category = Category(
        id: Helpers.generateId(),
        name: categoryData['name'] as String,
        type: transactionTypeExpense,
        iconCode: categoryData['iconCode'] as int,
        colorHex: categoryData['colorHex'] as String,
        isDefault: true,
        isActive: true,
      );
      await categoriesBox.put(category.id, category);
    }
    
    // Add default income categories
    for (var categoryData in defaultIncomeCategories) {
      final category = Category(
        id: Helpers.generateId(),
        name: categoryData['name'] as String,
        type: transactionTypeIncome,
        iconCode: categoryData['iconCode'] as int,
        colorHex: categoryData['colorHex'] as String,
        isDefault: true,
        isActive: true,
      );
      await categoriesBox.put(category.id, category);
    }
  }

  static Box<Category> getCategoriesBox() {
    return Hive.box<Category>(categoriesBoxName);
  }

  static Box<Transaction> getTransactionsBox() {
    return Hive.box<Transaction>(transactionsBoxName);
  }
}

