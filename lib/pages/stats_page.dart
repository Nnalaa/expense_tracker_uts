import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/transaction_model.dart';

class StatsPage extends StatelessWidget {
  final List<TransactionModel> transactions;

  const StatsPage({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {

    double makanan = 0;
    double transport = 0;
    double belanja = 0;
    double gaji = 0;

    for (var item in transactions) {

      switch (item.category) {
        case "Makanan":
          makanan += item.amount;
          break;

        case "Transport":
          transport += item.amount;
          break;

        case "Belanja":
          belanja += item.amount;
          break;

        case "Gaji":
          gaji += item.amount;
          break;
      }
    }

    final total =
        makanan +
            transport +
            belanja +
            gaji;

    if (total == 0) {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Statistics"),
        ),
        body: const Center(
          child: Text(
            "Belum ada data",
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor:
      const Color(0xfff5f7fa),

      appBar: AppBar(
        title: const Text(
          "Statistics",
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding:
          const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              const Text(
                "Statistik Transaksi",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 250,
                child: PieChart(
                  PieChartData(
                    sections: [

                      PieChartSectionData(
                        value: makanan,
                        title:
                        "${((makanan / total) * 100).toStringAsFixed(0)}%",
                        color: Colors.orange,
                        radius: 90,
                      ),

                      PieChartSectionData(
                        value: transport,
                        title:
                        "${((transport / total) * 100).toStringAsFixed(0)}%",
                        color: Colors.blue,
                        radius: 90,
                      ),

                      PieChartSectionData(
                        value: belanja,
                        title:
                        "${((belanja / total) * 100).toStringAsFixed(0)}%",
                        color: Colors.green,
                        radius: 90,
                      ),

                      PieChartSectionData(
                        value: gaji,
                        title:
                        "${((gaji / total) * 100).toStringAsFixed(0)}%",
                        color: Colors.purple,
                        radius: 90,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              categoryTile(
                Colors.orange,
                "Makanan",
                makanan,
              ),

              categoryTile(
                Colors.blue,
                "Transport",
                transport,
              ),

              categoryTile(
                Colors.green,
                "Belanja",
                belanja,
              ),

              categoryTile(
                Colors.purple,
                "Gaji",
                gaji,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget categoryTile(
      Color color,
      String title,
      double amount,
      ) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
        ),
        title: Text(title),
        trailing: Text(
          "Rp ${amount.toStringAsFixed(0)}",
        ),
      ),
    );
  }
}