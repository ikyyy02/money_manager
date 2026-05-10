import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../providers/category_provider.dart';
import '../utils/helpers.dart';
import '../utils/constants.dart';

class AddCategoryScreen extends StatefulWidget {
  final Category? category;
  final String? initialType;

  const AddCategoryScreen({
    super.key,
    this.category,
    this.initialType,
  });

  @override
  State<AddCategoryScreen> createState() => _AddCategoryScreenState();
}

class _AddCategoryScreenState extends State<AddCategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  
  String _selectedType = transactionTypeExpense;
  int _selectedIconCode = 0xe56a; // Default icon
  String _selectedColorHex = '#FF6B6B';
  bool _isLoading = false;

  // Predefined colors
  final List<String> _colors = [
    '#FF6B6B', '#4ECDC4', '#FFE66D', '#95E1D3', '#F38181',
    '#51CF66', '#74C0FC', '#FFD43B', '#FF8787', '#A8E6CF',
    '#FFD93D', '#6BCB77', '#4D96FF', '#9B59B6', '#E74C3C',
  ];

  // Common Material Icons
  final List<int> _icons = [
    0xe56a, // restaurant
    0xe531, // directions_car
    0xe8cc, // fastfood
    0xe227, // receipt
    0xe30a, // movie
    0xe8ef, // account_balance_wallet
    0xe8f9, // work
    0xe227, // card_giftcard
    0xe0ca, // shopping_cart
    0xe0be, // home
    0xe0b9, // local_gas_station
    0xe0c8, // flight
    0xe0b8, // hotel
    0xe0b7, // restaurant_menu
    0xe0b6, // coffee
    0xe0b5, // fitness_center
    0xe0b4, // school
    0xe0b3, // medical_services
    0xe0b2, // pets
    0xe0b1, // sports_esports
  ];

  @override
  void initState() {
    super.initState();
    if (widget.category != null) {
      _nameController.text = widget.category!.name;
      _selectedType = widget.category!.type;
      _selectedIconCode = widget.category!.iconCode;
      _selectedColorHex = widget.category!.colorHex;
    } else if (widget.initialType != null) {
      _selectedType = widget.initialType!;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveCategory() async {
    if (!_formKey.currentState!.validate()) return;

    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);

    // Check for duplicate name
    if (categoryProvider.hasDuplicateName(
        _nameController.text.trim(), _selectedType,
        excludeId: widget.category?.id)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('A category with this name already exists'),
          ),
        );
      }
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final category = Category(
      id: widget.category?.id ?? Helpers.generateId(),
      name: _nameController.text.trim(),
      type: _selectedType,
      iconCode: _selectedIconCode,
      colorHex: _selectedColorHex,
      isDefault: widget.category?.isDefault ?? false,
      isActive: widget.category?.isActive ?? true,
    );

    try {
      bool success;
      if (widget.category != null) {
        success = await categoryProvider.updateCategory(category);
      } else {
        success = await categoryProvider.addCategory(category);
      }

      if (mounted) {
        if (success) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                widget.category != null
                    ? 'Category updated'
                    : 'Category added',
              ),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('A category with this name already exists'),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.category != null;
    final categoryProvider = Provider.of<CategoryProvider>(context, listen: false);
    final canChangeType = !isEdit || 
        (widget.category != null && !categoryProvider.isCategoryUsed(widget.category!.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit Category' : 'Add Category'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Name
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Category Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter a category name';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),

            // Type Selection (only if can change)
            if (canChangeType)
              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: transactionTypeExpense,
                    label: Text('Expense'),
                  ),
                  ButtonSegment(
                    value: transactionTypeIncome,
                    label: Text('Income'),
                  ),
                ],
                selected: {_selectedType},
                onSelectionChanged: (Set<String> newSelection) {
                  setState(() {
                    _selectedType = newSelection.first;
                  });
                },
              ),
            if (canChangeType) const SizedBox(height: 24),

            // Icon Selection
            Text(
              'Select Icon',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _icons.map((iconCode) {
                final isSelected = iconCode == _selectedIconCode;
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedIconCode = iconCode;
                    });
                  },
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Color(int.parse(_selectedColorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000).withOpacity(0.2)
                          : Colors.grey[200],
                      border: Border.all(
                        color: isSelected
                            ? Color(int.parse(_selectedColorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000)
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      IconData(iconCode, fontFamily: 'MaterialIcons'),
                      color: isSelected
                          ? Color(int.parse(_selectedColorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000)
                          : Colors.grey[600],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 24),

            // Color Selection
            Text(
              'Select Color',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _colors.map((colorHex) {
                final isSelected = colorHex == _selectedColorHex;
                final color = Color(int.parse(colorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000);
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedColorHex = colorHex;
                    });
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 24)
                        : null,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 32),

            // Preview
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Color(int.parse(_selectedColorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000).withOpacity(0.2),
                      child: Icon(
                        IconData(_selectedIconCode, fontFamily: 'MaterialIcons'),
                        color: Color(int.parse(_selectedColorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        _nameController.text.isEmpty
                            ? 'Category Preview'
                            : _nameController.text,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Save Button
            ElevatedButton(
              onPressed: _isLoading ? null : _saveCategory,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      isEdit ? 'Update Category' : 'Add Category',
                      style: const TextStyle(fontSize: 16),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

