import 'package:flutter/material.dart';

class IndexDec extends StatelessWidget {
  final List<Map<String, Object>> summary;
  final int indexNumber;
  const IndexDec(this.indexNumber, this.summary, {super.key});
  Color setColor() {
    if (summary[indexNumber]['chosen_answer'] ==
        summary[indexNumber]['correct_answer']) {
      return const Color.fromARGB(255, 166, 242, 175);
    } else {
      return const Color.fromARGB(255, 239, 143, 136);
    }
  }

  @override
  Widget build(context) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(color: setColor(), shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Text(
        '${indexNumber + 1}',
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      ),
    );
  }
}
