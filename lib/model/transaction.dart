class Transaction {
  final String category;
  final double amount;
  final DateTime date;

  Transaction({required this.category, required this.amount, required this.date});

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      category: json['category'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
    );
  }
  Map<String, dynamic> toJson() => {
    'category': category,
    'amount': amount,
    'date': date.toIso8601String(),
  };
}
