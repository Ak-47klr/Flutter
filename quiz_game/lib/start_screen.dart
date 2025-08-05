import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  final void Function() startQuiz;
  const StartScreen(this.startQuiz, {super.key});
  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/quiz-logo.png',
          width: 250,
          color: const Color.fromARGB(190, 221, 219, 225),
        ),
        SizedBox(height: 50),
        Text(
          'Learn Flutter the fun way!',
          style: TextStyle(color: const Color.fromARGB(255, 214, 213, 213)),
        ),
        SizedBox(height: 50),
        ElevatedButton.icon(
          onPressed: startQuiz,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color.fromARGB(255, 117, 76, 187),
          ),
          icon: Icon(Icons.arrow_right_alt, color: Colors.white),
          label: Text('Start Quiz', style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}
