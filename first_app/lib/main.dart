import 'package:flutter/material.dart';
import 'package:first_app/gradient_container.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        body: GradeientContainer(const Color.fromARGB(255, 99, 53, 178),
            const Color.fromARGB(255, 109, 73, 171)),
      ),
    ),
  );
}
