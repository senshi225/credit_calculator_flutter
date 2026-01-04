import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const CreditApp());
}

class CreditApp extends StatelessWidget {
  const CreditApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Кредитный калькулятор',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const CreditCalculator(),
    );
  }
}

class CreditCalculator extends StatefulWidget {
  const CreditCalculator({super.key});

  @override
  State<CreditCalculator> createState() => _CreditCalculatorState();
}

class _CreditCalculatorState extends State<CreditCalculator> {
  final amountController = TextEditingController();
  final rateController = TextEditingController();
  final monthsController = TextEditingController();

  double monthlyPayment = 0;
  double totalPayment = 0;
  double overpayment = 0;

  void calculate() {
    final amount = double.tryParse(amountController.text) ?? 0;
    final rate = double.tryParse(rateController.text) ?? 0;
    final months = int.tryParse(monthsController.text) ?? 0;

    if (amount <= 0 || rate <= 0 || months <= 0) return;

    final monthlyRate = rate / 12 / 100;

    monthlyPayment = amount *
        (monthlyRate * pow(1 + monthlyRate, months)) /
        (pow(1 + monthlyRate, months) - 1);

    totalPayment = monthlyPayment * months;
    overpayment = totalPayment - amount;

    setState(() {});
  }

  Widget buildField({
    required String label,
    required TextEditingController controller,
  }) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget buildResultCard(String title, double value) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 14)),
            const SizedBox(height: 6),
            Text(
              value.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAuthorFooter() {
    return Column(
      children: const [
        SizedBox(height: 24),
        Divider(),
        SizedBox(height: 8),
        Text(
          'Сделал: Мирзаев А. А.',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        Text(
          'Группа: 036-22',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 8),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Кредитный калькулятор'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildField(
              label: 'Сумма кредита',
              controller: amountController,
            ),
            const SizedBox(height: 12),
            buildField(
              label: 'Процентная ставка (%)',
              controller: rateController,
            ),
            const SizedBox(height: 12),
            buildField(
              label: 'Срок (в месяцах)',
              controller: monthsController,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculate,
                child: const Text('Рассчитать'),
              ),
            ),
            const SizedBox(height: 20),
            if (monthlyPayment > 0)
              Column(
                children: [
                  buildResultCard(
                    'Ежемесячный платёж',
                    monthlyPayment,
                  ),
                  const SizedBox(height: 10),
                  buildResultCard(
                    'Общая сумма выплат',
                    totalPayment,
                  ),
                  const SizedBox(height: 10),
                  buildResultCard(
                    'Переплата по кредиту',
                    overpayment,
                  ),
                ],
              ),
            buildAuthorFooter(),
          ],
        ),
      ),
    );
  }
}
