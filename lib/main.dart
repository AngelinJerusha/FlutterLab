import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      home: InputScreen(),
      debugShowCheckedModeBanner: false,
    ));

// 🧾 Screen 1: Input
class InputScreen extends StatefulWidget {
  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  final income = TextEditingController();
  final rent = TextEditingController();
  final food = TextEditingController();
  final transport = TextEditingController();
  final others = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Monthly Budget")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: income, decoration: InputDecoration(labelText: "Monthly Income")),
            TextField(controller: rent, decoration: InputDecoration(labelText: "Rent / EMI")),
            TextField(controller: food, decoration: InputDecoration(labelText: "Food Expenses")),
            TextField(controller: transport, decoration: InputDecoration(labelText: "Transport")),
            TextField(controller: others, decoration: InputDecoration(labelText: "Other Expenses")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Show Result"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ResultScreen(
                      income: double.tryParse(income.text) ?? 0,
                      rent: double.tryParse(rent.text) ?? 0,
                      food: double.tryParse(food.text) ?? 0,
                      transport: double.tryParse(transport.text) ?? 0,
                      others: double.tryParse(others.text) ?? 0,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// 📊 Screen 2: Result
class ResultScreen extends StatelessWidget {
  final double income, rent, food, transport, others;
  ResultScreen({required this.income, required this.rent, required this.food, required this.transport, required this.others});

  @override
  Widget build(BuildContext context) {
    double balance = income - (rent + food + transport + others);
    bool overspending = balance < 0;

    return Scaffold(
      appBar: AppBar(title: Text("Result")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Monthly Income: ₹$income"),
            Text("Rent / EMI: ₹$rent"),
            Text("Food: ₹$food"),
            Text("Transport: ₹$transport"),
            Text("Others: ₹$others"),
            Divider(height: 30),
            Text(
              "Remaining Balance: ₹${balance.toStringAsFixed(2)}",
              style: TextStyle(
                  color: overspending ? Colors.red : Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
            SizedBox(height: 10),
            Text(
              overspending ? "⚠ You are overspending!" : "✅ You are saving money!",
              style: TextStyle(
                  color: overspending ? Colors.red : Colors.green,
                  fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}