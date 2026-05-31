import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class HistoryPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const HistoryPage({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        title: const Text("Transaction History"),
      ),
      body: transactions.isEmpty
          ? const Center(
        child: Text(
          "Belum ada transaksi",
          style: TextStyle(fontSize: 18),
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final item = transactions[index];

          return Card(
            margin: const EdgeInsets.only(
              bottom: 12,
            ),
            elevation: 2,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor:
                item.isIncome
                    ? Colors.green.shade100
                    : Colors.red.shade100,
                child: Icon(
                  item.isIncome
                      ? Icons.arrow_downward
                      : Icons.arrow_upward,
                  color: item.isIncome
                      ? Colors.green
                      : Colors.red,
                ),
              ),
              title: Text(item.title),
              subtitle: Text(item.category),
              trailing: Text(
                "${item.isIncome ? '+' : '-'} Rp ${item.amount.toStringAsFixed(0)}",
                style: TextStyle(
                  color: item.isIncome
                      ? Colors.green
                      : Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}