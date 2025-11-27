class TransactionItem {
  final String amount;
  final String description;
  final String time;
  final String date;
  final bool isPositive;

  const TransactionItem({
    required this.amount,
    required this.description,
    required this.time,
    required this.date,
    required this.isPositive,
  });
}
