import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final TextEditingController amountC = TextEditingController();

  String type = 'Pengeluaran';
  String category = 'Makan';

  final List<String> incomeCategories = [
    'Gaji',
    'Uang Saku',
    'Lainnya',
  ];

  final List<String> expenseCategories = [
    'Makan',
    'Transportasi',
    'Belanja',
    'Hiburan',
    'Lainnya',
  ];

  List<String> get currentCategories {
    return type == 'Pemasukan'
        ? incomeCategories
        : expenseCategories;
  }

  void changeType(String newType) {
    setState(() {
      type = newType;
      category = currentCategories.first;
    });
  }

  void save() {
    final amount = double.tryParse(amountC.text);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan nominal yang valid'),
        ),
      );
      return;
    }

    Provider.of<TransactionProvider>(
      context,
      listen: false,
    ).addTransaction(
      TransactionModel(
        category: category,
        type: type,
        amount: amount,
        date: DateTime.now().toString().substring(0, 10),
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    amountC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Transaksi"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: amountC,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Nominal",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: type,
              decoration: InputDecoration(
                labelText: "Jenis Transaksi",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: ['Pemasukan', 'Pengeluaran']
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  changeType(value);
                }
              },
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: category,
              decoration: InputDecoration(
                labelText: "Kategori",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: currentCategories
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    category = value;
                  });
                }
              },
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: save,
                child: const Padding(
                  padding: EdgeInsets.all(14),
                  child: Text(
                    "Simpan",
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}