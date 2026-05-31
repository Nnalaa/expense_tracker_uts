import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class AddPage extends StatefulWidget {
  final Function(TransactionModel) onAddTransaction;

  const AddPage({
    super.key,
    required this.onAddTransaction,
  });

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  String category = "Makanan";
  bool isIncome = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Transaction"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Nama Transaksi",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Nominal",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: category,
              decoration: const InputDecoration(
                labelText: "Kategori",
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: "Makanan",
                  child: Text("Makanan"),
                ),
                DropdownMenuItem(
                  value: "Transport",
                  child: Text("Transport"),
                ),
                DropdownMenuItem(
                  value: "Belanja",
                  child: Text("Belanja"),
                ),
                DropdownMenuItem(
                  value: "Gaji",
                  child: Text("Gaji"),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  category = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            RadioListTile(
              value: true,
              groupValue: isIncome,
              title: const Text("Income"),
              onChanged: (value) {
                setState(() {
                  isIncome = value!;
                });
              },
            ),

            RadioListTile(
              value: false,
              groupValue: isIncome,
              title: const Text("Expense"),
              onChanged: (value) {
                setState(() {
                  isIncome = value!;
                });
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                if (titleController.text.isEmpty ||
                    amountController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Isi semua data terlebih dahulu",
                      ),
                    ),
                  );
                  return;
                }

                final transaction = TransactionModel(
                  title: titleController.text,
                  amount: double.parse(
                    amountController.text,
                  ),
                  category: category,
                  isIncome: isIncome,
                );

                widget.onAddTransaction(
                  transaction,
                );

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Transaksi berhasil ditambahkan",
                    ),
                  ),
                );

                titleController.clear();
                amountController.clear();
              },
              child: const Text(
                "Simpan",
              ),
            ),
          ],
        ),
      ),
    );
  }
}