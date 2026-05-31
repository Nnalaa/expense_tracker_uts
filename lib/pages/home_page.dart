import 'package:flutter/material.dart';

import '../models/transaction_model.dart';

import 'dashboard_page.dart';
import 'stats_page.dart';
import 'add_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  int currentIndex = 0;

  List<TransactionModel> transactions = [
    TransactionModel(
      title: "Gaji Bulanan",
      amount: 3000000,
      category: "Gaji",
      isIncome: true,
    ),

    TransactionModel(
      title: "Makan Siang",
      amount: 25000,
      category: "Makanan",
      isIncome: false,
    ),

    TransactionModel(
      title: "Bensin",
      amount: 50000,
      category: "Transport",
      isIncome: false,
    ),
  ];

  void addTransaction(
      TransactionModel transaction) {
    setState(() {
      transactions.add(transaction);
      currentIndex = 3;
    });
  }

  @override
  Widget build(BuildContext context) {

    final pages = [
      DashboardPage(
        transactions: transactions,
      ),

      StatsPage(
        transactions: transactions,
      ),

      AddPage(
        onAddTransaction:
        addTransaction,
      ),

      HistoryPage(
        transactions: transactions,
      ),

      const ProfilePage(),
    ];

    return Scaffold(
      body: pages[currentIndex],

      bottomNavigationBar:
      BottomNavigationBar(
        currentIndex: currentIndex,
        type:
        BottomNavigationBarType.fixed,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "Stats",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: "Add",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: "History",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}