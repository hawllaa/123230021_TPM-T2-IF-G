import 'package:flutter/material.dart';
import '../services/currency_service.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController controller = TextEditingController();

  String selectedCurrency = 'USD';
  String result = '';
  bool isLoading = false;

  final List<String> currencies = [
    'USD',
    'JPY',
    'KRW',
  ];

  Future<void> convertCurrency() async {
    final amount = double.tryParse(controller.text);

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan nominal yang valid'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
      result = '';
    });

    try {
      final data = await CurrencyService.getRates();
      final rates = data['rates'];

      final converted =
          amount * (rates[selectedCurrency] as num).toDouble();

      setState(() {
        result =
            'Rp ${amount.toStringAsFixed(0)} = '
            '${converted.toStringAsFixed(2)} $selectedCurrency';
      });
    } catch (e) {
      setState(() {
        result = 'Gagal mengambil data kurs';
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget buildResultBox() {
    if (result.isEmpty) return const SizedBox();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 151, 184, 255),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        result,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Konversi Mata Uang"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Masukkan Rupiah",
                hintText: "Contoh: 500000",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: selectedCurrency,
              decoration: InputDecoration(
                labelText: "Pilih Mata Uang",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              items: currencies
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
                    selectedCurrency = value;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : convertCurrency,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text(
                          "Konversikan",
                          style: TextStyle(fontSize: 16),
                        ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            buildResultBox(),
          ],
        ),
      ),
    );
  }
}