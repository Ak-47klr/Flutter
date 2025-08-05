import 'package:flutter/material.dart';
import 'dart:math';

var randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  int diceImageNumber = 2;
  void diceButton() {
    setState(() {
      diceImageNumber = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-images/dice-$diceImageNumber.png',
          width: 200,
        ),
        SizedBox(
          height: 20,
        ),
        ElevatedButton(
          onPressed: diceButton,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 45, 43, 43),
            padding: EdgeInsets.all(20),
          ),
          child: Text(
            'Roll dice',
            style: TextStyle(color: Colors.white),
          ),
        )
      ],
    );
  }
}
