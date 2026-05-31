import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class DashboardPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const DashboardPage({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    double income = 0;
    double expense = 0;

    for (var item in transactions) {
      if (item.isIncome) {
        income += item.amount;
      } else {
        expense += item.amount;
      }
    }

    double balance = income - expense;

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Expense Tracker",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Text(
              "Halo, Nala 👋",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius:
                BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Total Balance",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Rp ${balance.toStringAsFixed(0)}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Container(
                    padding:
                    const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.arrow_downward,
                          color: Colors.green,
                        ),
                        const SizedBox(height: 5),
                        const Text("Income"),
                        Text(
                          "Rp ${income.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Container(
                    padding:
                    const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.arrow_upward,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 5),
                        const Text("Expense"),
                        Text(
                          "Rp ${expense.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}