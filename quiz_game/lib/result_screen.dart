import 'package:flutter/material.dart';
import 'package:quiz_game/data/questions.dart';
import 'package:quiz_game/question_summary.dart';

class ResultScreen extends StatelessWidget {
  final List<String> selectedAnswers;
  final void Function() switchState;
  List<Map<String, Object>> getSummarryData() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'chosen_answer': selectedAnswers[i],
      });
    }
    return summary;
  }

  const ResultScreen(this.switchState, this.selectedAnswers, {super.key});
  @override
  Widget build(context) {
    final summarydata = getSummarryData();
    final numQuestions = questions.length;
    final chosenAnswers =
        summarydata.where((data) {
          return data['chosen_answer'] == data['correct_answer'];
        }).length;
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            
            Text('You answered $chosenAnswers out of $numQuestions correctly!',
            style: TextStyle(color: const Color.fromARGB(192, 226, 191, 226),fontWeight:FontWeight.bold,fontSize: 20 ),),
            SizedBox(height: 30),
            QuestionSummary(summarydata),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                selectedAnswers.clear();
                switchState();
              },
              child: Text('Restart'),
            ),
          ],
        ),
      ),
    );
  }
}
