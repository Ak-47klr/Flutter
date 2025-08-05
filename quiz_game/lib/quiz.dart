import 'package:flutter/material.dart';
import 'package:quiz_game/question_screen.dart';
import 'package:quiz_game/start_screen.dart';
import 'package:quiz_game/data/questions.dart';
import 'package:quiz_game/result_screen.dart';
class Quiz extends StatefulWidget {
  const Quiz({super.key});
  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {
  Widget? currentScreen;
  final List<String> selectedAnswers = [];
  @override
  void initState() {
    super.initState();
    currentScreen = StartScreen(switchState);
  }
  void onRestart()
  {
    setState(() {
      currentScreen=StartScreen(switchState);
    });
  }
  void switchState() {
    setState(() {
      currentScreen = QuestionsScreen(storeAnswer);
    });
  }

  void storeAnswer(String choosedAnswer) {
    selectedAnswers.add(choosedAnswer);
    if (selectedAnswers.length == questions.length) {
      setState(() {
        currentScreen = ResultScreen(onRestart,selectedAnswers);
      });
    }
  }

  @override
  Widget build(conetext) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 109, 64, 186),
              const Color.fromARGB(255, 117, 76, 187),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(child: currentScreen),
      ),
    );
  }
}
