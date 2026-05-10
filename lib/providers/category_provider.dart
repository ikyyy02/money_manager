import 'package:flutter/material.dart';
import '../models/category.dart';
import '../services/category_service.dart';

class CategoryProvider with ChangeNotifier {
  final CategoryService _categoryService = CategoryService();
  List<Category> _categories = [];
  bool _isLoading = false;

  List<Category> get categories => _categories;
  bool get isLoading => _isLoading;

  CategoryProvider() {
    loadCategories();
  }

  Future<void> loadCategories() async {
    _isLoading = true;
    notifyListeners();

    _categories = _categoryService.getAllCategories();
    
    _isLoading = false;
    notifyListeners();
  }

  List<Category> getCategoriesByType(String type) {
    return _categoryService.getCategoriesByType(type);
  }

  Category? getCategoryById(String id) {
    return _categoryService.getCategoryById(id);
  }

  Future<bool> addCategory(Category category) async {
    // Validate duplicate name
    if (_categoryService.hasDuplicateName(category.name, category.type)) {
      return false;
    }

    await _categoryService.addCategory(category);
    await loadCategories();
    return true;
  }

  Future<bool> updateCategory(Category category) async {
    // Validate duplicate name (excluding current category)
    if (_categoryService.hasDuplicateName(
        category.name, category.type, excludeId: category.id)) {
      return false;
    }

    await _categoryService.updateCategory(category);
    await loadCategories();
    return true;
  }

  Future<bool> deleteCategory(String categoryId) async {
    final success = await _categoryService.deleteCategory(categoryId);
    if (success) {
      await loadCategories();
    }
    return success;
  }

  bool isCategoryUsed(String categoryId) {
    return _categoryService.isCategoryUsed(categoryId);
  }

  bool hasDuplicateName(String name, String type, {String? excludeId}) {
    return _categoryService.hasDuplicateName(name, type, excludeId: excludeId);
  }
}

