import 'package:flutter/material.dart';
import 'package:quiz_game/index_dec.dart';

class QuestionSummary extends StatelessWidget {
  final List<Map<String, Object>> summaryData;
  const QuestionSummary(this.summaryData, {super.key});
  @override
  Widget build(context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children:
              summaryData.map((data) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                     crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IndexDec(((data['question_index'] as int)),summaryData),
                      Expanded(
                        child: Column(
                          children: [
                            Text((data['question']) as String,style: TextStyle(color: Colors.white,fontWeight: FontWeight.w500),),
                            SizedBox(height:5),
                            Text((data['chosen_answer']) as String,style: TextStyle(color: const Color.fromARGB(255, 245, 99, 196),fontWeight: FontWeight.w400),),
                            SizedBox(height:5),
                            Text((data['correct_answer']) as String,style: TextStyle(color: const Color.fromARGB(255, 8, 201, 14),fontWeight: FontWeight.w400),),
                          ],
                        
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
        ),
      ),
    );
  }
}
