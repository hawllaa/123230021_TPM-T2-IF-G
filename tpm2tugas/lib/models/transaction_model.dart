import 'dart:convert';

class TransactionModel {
  String category;
  String type;
  double amount;
  String date;

  TransactionModel({required this.category, required this.type, required this.amount, required this.date});

  Map<String, dynamic> toMap() => {
    'category': category,
    'type': type,
    'amount': amount,
    'date': date,
  };

  factory TransactionModel.fromMap(Map<String, dynamic> map) => TransactionModel(
    category: map['category'],
    type: map['type'],
    amount: map['amount'],
    date: map['date'],
  );

  static String encode(List<TransactionModel> items) => jsonEncode(items.map((e) => e.toMap()).toList());
  static List<TransactionModel> decode(String items) =>
      (jsonDecode(items) as List).map((e) => TransactionModel.fromMap(e)).toList();
}