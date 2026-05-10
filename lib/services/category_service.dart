import 'package:hive/hive.dart';
import '../models/category.dart';
import '../models/transaction.dart';
import '../services/database_service.dart';

class CategoryService {
  final Box<Category> _categoriesBox = DatabaseService.getCategoriesBox();
  final Box<Transaction> _transactionsBox = DatabaseService.getTransactionsBox();

  // Get all categories
  List<Category> getAllCategories() {
    return _categoriesBox.values.toList();
  }

  // Get categories by type
  List<Category> getCategoriesByType(String type) {
    return _categoriesBox.values
        .where((category) => category.type == type && category.isActive)
        .toList();
  }

  // Get category by ID
  Category? getCategoryById(String id) {
    return _categoriesBox.get(id);
  }

  // Add category
  Future<void> addCategory(Category category) async {
    await _categoriesBox.put(category.id, category);
  }

  // Update category
  Future<void> updateCategory(Category category) async {
    await _categoriesBox.put(category.id, category);
  }

  // Check if category is used in transactions
  bool isCategoryUsed(String categoryId) {
    return _transactionsBox.values
        .any((transaction) => transaction.categoryId == categoryId);
  }

  // Delete or deactivate category
  Future<bool> deleteCategory(String categoryId) async {
    final category = _categoriesBox.get(categoryId);
    if (category == null) return false;

    // Default categories cannot be deleted
    if (category.isDefault) {
      // Deactivate instead
      category.isActive = false;
      await _categoriesBox.put(categoryId, category);
      return true;
    }

    // If category is used, deactivate it
    if (isCategoryUsed(categoryId)) {
      category.isActive = false;
      await _categoriesBox.put(categoryId, category);
      return true;
    }

    // Otherwise, delete it
    await _categoriesBox.delete(categoryId);
    return true;
  }

  // Check for duplicate name within same type
  bool hasDuplicateName(String name, String type, {String? excludeId}) {
    return _categoriesBox.values.any((category) =>
        category.name.toLowerCase() == name.toLowerCase() &&
        category.type == type &&
        category.id != excludeId);
  }
}

