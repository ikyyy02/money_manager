# Architecture Documentation

## Overview

This is a **production-ready personal money management app** built with Flutter, following clean architecture principles and best practices.

## Architecture Decisions

### 1. Local Storage: Hive

**Why Hive over SQLite?**
- **Performance**: Hive is faster for key-value operations
- **Simplicity**: No SQL queries, easier to maintain
- **Type Safety**: Code generation ensures type safety
- **Offline-First**: Perfect for single-user, offline apps
- **Lightweight**: Minimal overhead, no complex migrations

### 2. State Management: Provider

**Why Provider?**
- **Built-in**: Part of Flutter ecosystem
- **Simple**: Easy to understand and maintain
- **Sufficient**: Perfect for this app's scope
- **No Over-Engineering**: Avoids unnecessary complexity

## Project Structure

```
lib/
├── main.dart                 # App entry point, providers setup
├── models/                  # Data models
│   ├── category.dart        # Category model with Hive adapter
│   ├── category.g.dart      # Generated Hive adapter
│   ├── transaction.dart     # Transaction model with Hive adapter
│   └── transaction.g.dart   # Generated Hive adapter
├── services/                # Business logic layer
│   ├── database_service.dart    # Hive initialization & seeding
│   ├── category_service.dart    # Category CRUD operations
│   └── transaction_service.dart # Transaction CRUD operations
├── providers/               # State management
│   ├── category_provider.dart   # Category state management
│   └── transaction_provider.dart # Transaction state management
├── screens/                # UI screens
│   ├── dashboard_screen.dart
│   ├── transaction_list_screen.dart
│   ├── add_transaction_screen.dart
│   ├── category_management_screen.dart
│   ├── add_category_screen.dart
│   └── settings_screen.dart
├── widgets/                 # Reusable UI components
│   ├── summary_card.dart
│   ├── transaction_card.dart
│   └── category_card.dart
└── utils/                   # Utilities
    ├── constants.dart        # App constants
    └── helpers.dart          # Helper functions
```

## Data Flow

```
UI (Screens/Widgets)
    ↓
Providers (State Management)
    ↓
Services (Business Logic)
    ↓
Hive (Local Storage)
```

## Key Features Implementation

### 1. Transaction Management
- **Add**: Form validation, category selection, date picker
- **Edit**: Pre-filled form, update existing transaction
- **Delete**: Confirmation dialog, cascade handling
- **Filter**: By type (Income/Expense) and date (monthly)

### 2. Category Management
- **Default Categories**: Pre-seeded, cannot be deleted
- **Custom Categories**: User-created with icon and color
- **Deactivation**: Used categories are deactivated, not deleted
- **Validation**: No duplicate names within same type

### 3. Balance Calculation
- **Real-time**: Calculated from all transactions
- **Monthly**: Income and expense summaries
- **Dashboard**: Visual representation with cards

## Design Patterns

### 1. Repository Pattern (via Services)
Services abstract data access, making it easy to switch storage backends if needed.

### 2. Provider Pattern
State management using Provider for reactive UI updates.

### 3. Single Responsibility
Each class has a single, well-defined responsibility.

## Data Models

### Transaction
```dart
- id: String (unique identifier)
- amount: double (transaction amount)
- type: String ('Income' or 'Expense')
- categoryId: String (reference to category)
- date: DateTime (transaction date)
- note: String? (optional note)
```

### Category
```dart
- id: String (unique identifier)
- name: String (category name)
- type: String ('Income' or 'Expense')
- iconCode: int (Material Icons code point)
- colorHex: String (hex color code)
- isDefault: bool (cannot be deleted if true)
- isActive: bool (can be deactivated)
```

## Default Categories

### Expense Categories
- Food (🍽️)
- Transport (🚗)
- Snacks (🍔)
- Bills (🧾)
- Entertainment (🎬)

### Income Categories
- Salary (💰)
- Freelance (💼)
- Bonus (🎁)

## State Management Flow

1. **User Action** → Screen calls Provider method
2. **Provider** → Calls Service method
3. **Service** → Updates Hive storage
4. **Provider** → Notifies listeners
5. **UI** → Rebuilds with new data

## Error Handling

- Form validation with user-friendly messages
- Try-catch blocks in async operations
- SnackBars for user feedback
- Confirmation dialogs for destructive actions

## Performance Considerations

- **Lazy Loading**: Categories and transactions loaded on demand
- **Efficient Queries**: Hive's fast key-value lookups
- **Minimal Rebuilds**: Provider's selective updates
- **Sorted Lists**: Transactions sorted once, displayed efficiently

## Future Enhancements (Not Implemented)

- Export/Import data
- Charts and graphs
- Recurring transactions
- Budget tracking
- Multiple currencies
- Backup to cloud (optional)

## Testing Strategy

The app is structured to be easily testable:
- Services can be mocked
- Providers can be tested in isolation
- UI widgets are stateless where possible

## Code Quality

- ✅ Clean, readable code
- ✅ Consistent naming conventions
- ✅ Proper separation of concerns
- ✅ Type-safe models
- ✅ Error handling
- ✅ User feedback
- ✅ Material 3 design
- ✅ Responsive UI

