import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/transaction_provider.dart';
import 'detail_page.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat')),
      body: ListView.builder(
        itemCount: provider.transactions.length,
        itemBuilder: (context, i) {
          final item = provider.transactions[i];
          return ListTile(
            title: Text(item.category),
            subtitle: Text(item.date),
            trailing: Text('Rp${item.amount.toStringAsFixed(0)}'),
            onTap: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>DetailPage(item: item))),
          );
        },
      ),
    );
  }
}