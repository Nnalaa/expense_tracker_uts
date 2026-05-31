class TransactionModel {
  final String title;
  final double amount;
  final String category;
  final bool isIncome;

  TransactionModel({
    required this.title,
    required this.amount,
    required this.category,
    required this.isIncome,
  });
}