import 'package:flutter/material.dart';
import 'package:first_app/dice_roller.dart';
class GradeientContainer extends StatelessWidget {
  final Color topLeftColor, bottomRightColor;
  const GradeientContainer(this.topLeftColor, this.bottomRightColor,
      {super.key});
  @override
  Widget build(context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            topLeftColor,
            bottomRightColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Center(
        child: DiceRoller()
      ),
    );
  }
}
