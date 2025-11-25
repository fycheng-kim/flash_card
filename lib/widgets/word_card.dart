import 'package:flutter/material.dart';

class WordCard extends StatelessWidget {
  final String word;

  const WordCard({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    return Text(
      word,
      style: const TextStyle(
        fontSize: 40,
        fontWeight: FontWeight.bold,
      ),
      textAlign: TextAlign.center,
    );
  }
}