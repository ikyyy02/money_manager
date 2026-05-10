import 'package:hive/hive.dart';

part 'category.g.dart';

@HiveType(typeId: 0)
class Category extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  String type; // 'Income' or 'Expense'

  @HiveField(3)
  int iconCode; // Material Icons code point

  @HiveField(4)
  String colorHex; // Hex color code

  @HiveField(5)
  bool isDefault; // Cannot be deleted if true

  @HiveField(6)
  bool isActive; // Can be deactivated

  Category({
    required this.id,
    required this.name,
    required this.type,
    required this.iconCode,
    required this.colorHex,
    this.isDefault = false,
    this.isActive = true,
  });

  // Helper method to get Color from hex
  int get colorValue {
    return int.parse(colorHex.replaceFirst('#', ''), radix: 16) + 0xFF000000;
  }
}

