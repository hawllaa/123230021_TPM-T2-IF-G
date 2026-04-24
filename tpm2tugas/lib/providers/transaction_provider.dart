import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  List<TransactionModel> transactions = [];

  double get income => transactions.where((e) => e.type == 'Pemasukan').fold(0, (a,b) => a + b.amount);
  double get expense => transactions.where((e) => e.type == 'Pengeluaran').fold(0, (a,b) => a + b.amount);
  double get balance => income - expense;

  Future<void> addTransaction(TransactionModel item) async {
    transactions.add(item);
    await saveTransactions();
    notifyListeners();
  }

  Future<void> saveTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('transactions', TransactionModel.encode(transactions));
  }

  Future<void> loadTransactions() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('transactions');
    if (data != null) {
      transactions = TransactionModel.decode(data);
      notifyListeners();
    }
  }
}