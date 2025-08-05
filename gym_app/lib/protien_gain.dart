import 'package:flutter/material.dart';
import 'package:gym_app/models/gain.dart';

class ProtienGain extends StatefulWidget {
  const ProtienGain({super.key});
  @override
  State<ProtienGain> createState() {
    return _ProtienGainState();
  }
}

class _ProtienGainState extends State<ProtienGain> {
  final List<Gain> _registeredGains = [
    Gain(
      amountInGram: 20,
      foodTime: Category.breakfast,
      itemName: 'Chicken',
      proteinPerGram: 5,
    ),
    Gain(
      amountInGram: 10,
      foodTime: Category.snacks,
      itemName: 'Pizza',
      proteinPerGram: 2,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Protein Chart intake today'),
          ]
          ),
    );
  }
}
