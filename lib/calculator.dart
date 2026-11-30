import 'package:flutter/material.dart';

import 'main.dart';
import 'history.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  TextEditingController capacityController = TextEditingController(text: '');
  TextEditingController voltageController = TextEditingController(text: '');
  TextEditingController loadController = TextEditingController(text: '');
  TextEditingController usableController = TextEditingController(text: '');

  String energyText = '--';
  String runtimeText = '--';
  String minutesText = '';
  String errorMessage = '';

  List<Map<String, dynamic>> history = [];

  void calculate() {
    double? capacity = double.tryParse(capacityController.text);
    double? voltage = double.tryParse(voltageController.text);
    double? load = double.tryParse(loadController.text);
    double? usable = double.tryParse(usableController.text);

    if (capacity == null || voltage == null || load == null || usable == null) {
      setState(() {
        errorMessage = 'Please fill all fields with valid numbers.';
      });
      return;
    }

    if (capacity <= 0 ||
        voltage <= 0 ||
        load <= 0 ||
        usable <= 0 ||
        usable > 100) {
      setState(() {
        errorMessage = 'Values must be greater than 0 (usable from 1 to 100).';
      });
      return;
    }

    double energy = capacity * voltage * (usable / 100); // usable energy (Wh)
    double runtime = energy / load; // hours

    int totalMinutes = (runtime * 60).round();
    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    setState(() {
      errorMessage = '';
      energyText = energy.toStringAsFixed(0);
      runtimeText = runtime.toStringAsFixed(1);
      minutesText = '$hours h $minutes min';

      DateTime now = DateTime.now();
      history.insert(0, {
        'capacity': capacityController.text,
        'voltage': voltageController.text,
        'load': loadController.text,
        'usable': usableController.text,
        'energy': energyText,
        'runtime': runtimeText,
        'time': '${now.hour}:${now.minute.toString().padLeft(2, '0')}',
      });
    });
  }

  void clearResult() {
    setState(() {
      energyText = '--';
      runtimeText = '--';
      minutesText = '';
      errorMessage = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'BATTERY RUNTIME',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: kNavy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Estimate your backup power',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: kGray),
                ),
                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: buildField('CAPACITY (Ah)', capacityController),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: buildField('VOLTAGE (V)', voltageController),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: buildField('LOAD (W)', loadController)),
                    const SizedBox(width: 16),
                    Expanded(child: buildField('USABLE (%)', usableController)),
                  ],
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: kGreenBox,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Usable stored energy: $energyText Wh',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0B6E5F),
                    ),
                  ),
                ),

                if (errorMessage != '')
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kTeal,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'ESTIMATE RUNTIME',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: kYellowBox,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'ESTIMATED BACKUP TIME',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: kBrown,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$runtimeText hours',
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: kNavy,
                        ),
                      ),
                      if (minutesText != '')
                        Text(minutesText, style: const TextStyle(color: kGray)),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                TextButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => HistoryPage(history: history),
                      ),
                    );
                  },
                  icon: const Icon(Icons.history, color: kTeal),
                  label: const Text(
                    'VIEW HISTORY',
                    style: TextStyle(color: kTeal, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: kGray,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (value) => clearResult(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kNavy,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: kInputFill,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: kBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: kTeal, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
