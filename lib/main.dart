
import 'calculator.dart';
import 'package:flutter/material.dart';


const Color kNavy = Color(0xFF1B3A4B); // titles and numbers
const Color kGray = Color(0xFF5F6B73); // labels
const Color kTeal = Color(0xFF009688); // button
const Color kBackground = Color(0xFFF3F7F5); // page background
const Color kInputFill = Color(0xFFF4F8F8); // input boxes
const Color kBorder = Color(0xFFDCE8E6); // input borders
const Color kGreenBox = Color(0xFFEAF6F3); // stored energy box
const Color kYellowBox = Color(0xFFFFF4D6); // result box
const Color kBrown = Color(0xFF8A6D2B); // result label

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Battery Runtime',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'serif',
        colorScheme: ColorScheme.fromSeed(seedColor: kTeal),
        scaffoldBackgroundColor: kBackground,
      ),
      home: const CalculatorPage(),
    );
  }
}
