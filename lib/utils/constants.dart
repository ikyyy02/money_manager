// Default Expense Categories
const List<Map<String, dynamic>> defaultExpenseCategories = [
  {
    'name': 'Food',
    'iconCode': 0xe56a, // Icons.restaurant
    'colorHex': '#FF6B6B',
  },
  {
    'name': 'Transport',
    'iconCode': 0xe531, // Icons.directions_car
    'colorHex': '#4ECDC4',
  },
  {
    'name': 'Snacks',
    'iconCode': 0xe8cc, // Icons.fastfood
    'colorHex': '#FFE66D',
  },
  {
    'name': 'Bills',
    'iconCode': 0xe227, // Icons.receipt
    'colorHex': '#95E1D3',
  },
  {
    'name': 'Entertainment',
    'iconCode': 0xe30a, // Icons.movie
    'colorHex': '#F38181',
  },
];

// Default Income Categories
const List<Map<String, dynamic>> defaultIncomeCategories = [
  {
    'name': 'Salary',
    'iconCode': 0xe8ef, // Icons.account_balance_wallet
    'colorHex': '#51CF66',
  },
  {
    'name': 'Freelance',
    'iconCode': 0xe8f9, // Icons.work
    'colorHex': '#74C0FC',
  },
  {
    'name': 'Bonus',
    'iconCode': 0xe227, // Icons.card_giftcard
    'colorHex': '#FFD43B',
  },
];

// Transaction Types
const String transactionTypeIncome = 'Income';
const String transactionTypeExpense = 'Expense';

// Hive Box Names
const String categoriesBoxName = 'categories';
const String transactionsBoxName = 'transactions';

