import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class DetailPage extends StatelessWidget {
  final TransactionModel item;
  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kategori: ${item.category}'),
            Text('Jenis: ${item.type}'),
            Text('Nominal: Rp${item.amount.toStringAsFixed(0)}'),
            Text('Tanggal: ${item.date}'),
          ],
        ),
      ),
    );
  }
}