import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Список элементов',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const PowersOfTwoPage(),
    );
  }
}

class PowersOfTwoPage extends StatelessWidget {
  const PowersOfTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: const Text(
          'Список элементов',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.builder(
        itemCount: null, // бесконечный
        itemBuilder: (context, index) {
          final BigInt value = BigInt.two.pow(index);
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              '2 ^ $index = $value',
              style: const TextStyle(fontSize: 16),
            ),
          );
        },
      ),
    );
  }
}