# Uang Iky - Personal Finance Tracking App

A simple, fast, and pleasant offline-first Flutter app for daily personal finance tracking.

## 🎯 Features

- **Transactions Management**
  - Add Income and Expense transactions
  - Edit and delete transactions
  - Filter by type (Income/Expense) and date
  - Optional notes for each transaction

- **Balance Tracking**
  - Real-time balance calculation (Income - Expense)
  - Monthly income and expense summaries
  - Dashboard with current balance and monthly statistics

- **Category Management**
  - Default categories for Income and Expense
  - Custom categories with icons and colors
  - Edit, deactivate, or delete categories
  - Categories cannot be deleted if used in transactions (deactivated instead)

- **Transaction History**
  - List view with latest transactions first
  - Daily and monthly filtering
  - Clean, intuitive UI

## 🏗️ Architecture

### Storage: Hive
**Why Hive?**
- Fast key-value storage, perfect for offline-first apps
- No SQL queries needed - simpler codebase
- Type-safe with code generation
- Excellent performance for small to medium datasets
- Built-in encryption support (if needed later)

### State Management: Provider
**Why Provider?**
- Simple and built-in Flutter solution
- Perfect for this app's scope
- No over-engineering
- Easy to understand and maintain

### Architecture Pattern
```
lib/
├── models/          # Data models with Hive adapters
├── services/        # Business logic and data access
├── providers/       # State management
├── screens/         # UI screens
├── widgets/         # Reusable UI components
└── utils/           # Helper functions and constants
```

## 📦 Dependencies

- `hive` & `hive_flutter` - Local storage
- `provider` - State management
- `intl` - Date and currency formatting
- `path_provider` - File system paths for Hive

## 🚀 Getting Started

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Generate Hive adapters:**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

## 📱 App Structure

### Screens
- **Dashboard** - Main screen with balance, monthly summaries, and recent transactions
- **Transaction List** - Full transaction history with filters
- **Add/Edit Transaction** - Form to add or edit transactions
- **Category Management** - Manage categories (Expense/Income tabs)
- **Add/Edit Category** - Form to add or edit categories
- **Settings** - App settings and about

### Data Models

**Transaction**
- id, amount, type (Income/Expense), categoryId, date, note

**Category**
- id, name, type (Income/Expense), iconCode, colorHex, isDefault, isActive

### Default Categories

**Expense:**
- Food, Transport, Snacks, Bills, Entertainment

**Income:**
- Salary, Freelance, Bonus

## 🎨 Design

- Material 3 design system
- Clean, minimal UI
- Optimized for one-hand use
- Consistent icon and color usage
- Smooth navigation

## 📝 Notes

- All data is stored locally (offline-first)
- No authentication required (single-user app)
- Default categories cannot be deleted, only deactivated
- Categories used in transactions cannot be deleted, only deactivated
- Transaction type cannot be changed if category is already used

## 🔧 Development

The app follows Flutter best practices:
- Clean, readable, modular code
- Separation of concerns (models, services, providers, UI)
- Type-safe data models
- Proper error handling
- User-friendly feedback (SnackBars, dialogs)

## 📄 License

This is a personal project for daily finance tracking.
