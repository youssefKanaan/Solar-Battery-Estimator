import 'package:flutter/material.dart';

import 'main.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  // Text field controllers with default values
  TextEditingController capacityController = TextEditingController(text: '');
  TextEditingController voltageController = TextEditingController(text: '');
  TextEditingController loadController = TextEditingController(text: '');
  TextEditingController usableController = TextEditingController(text: '');

  // Results ('--' means not calculated yet)
  String energyText = '--';
  String runtimeText = '--';
  String minutesText = '';
  String errorMessage = '';

  // History list (kept in memory only, lost when the app closes)
  List<Map<String, dynamic>> history = [];

  // Checks the inputs, calculates and saves to history
  void calculate() {
    double? capacity = double.tryParse(capacityController.text);
    double? voltage = double.tryParse(voltageController.text);
    double? load = double.tryParse(loadController.text);
    double? usable = double.tryParse(usableController.text);

    // Empty fields or letters give null
    if (capacity == null || voltage == null || load == null || usable == null) {
      setState(() {
        errorMessage = 'Please fill all fields with valid numbers.';
      });
      return;
    }

    // Values must be positive (load > 0 prevents division by zero)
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

    // Formulas
    double energy = capacity * voltage * (usable / 100); // usable energy (Wh)
    double runtime = energy / load; // hours

    // Hours and minutes, e.g. 4.8 -> 4 h 48 min
    int totalMinutes = (runtime * 60).round();
    int hours = totalMinutes ~/ 60;
    int minutes = totalMinutes % 60;

    setState(() {
      errorMessage = '';
      energyText = energy.toStringAsFixed(0);
      runtimeText = runtime.toStringAsFixed(1);
      minutesText = '$hours h $minutes min';

      // Save in history (newest first)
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

  // Clears the old result when an input changes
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
    return Scaffold();
  }
}

