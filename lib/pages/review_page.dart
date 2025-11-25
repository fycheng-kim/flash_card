import 'dart:math';
import 'package:flutter/material.dart';

import '../models/review_item.dart';
import '../widgets/option_button.dart';
import '../widgets/word_card.dart';
import 'session_end_dialog.dart';

class ReviewPage extends StatefulWidget {
  final List<ReviewItem> items;

  const ReviewPage({super.key, required this.items});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  int index = 0;
  late DateTime startTime;
  late ReviewItem current;
  late List<String> options;

  final List<String> _builtInWords = [
    'Address',
    'Deer',
    'Job',
    'Eraser',
    'Eat',
    'Meeting',
    'Tuesday',
    'Room',
    'June'
    'Brother'
  ];

  @override
  void initState() {
    super.initState();
    _loadItem();
  }

  void _loadItem() {
    current = widget.items[index];
    List<String> wrongOptionsSource;

    if (widget.items.length < 5) {
      // Use the built-in list if the total number of words is less than 5
      wrongOptionsSource =
          _builtInWords.where((word) => word != current.correct).toList();
    } else {
      // Use other words from the user's list
      wrongOptionsSource = widget.items
          .where((item) => item.word != current.word)
          .map((item) => item.correct)
          .toList();
    }

    // Shuffle the source for wrong options
    wrongOptionsSource.shuffle(Random());

    // Take the first 2 as our wrong options
    final wrongOptions = wrongOptionsSource.take(2).toList();

    // Combine correct and wrong options and shuffle
    options = [current.correct, ...wrongOptions]..shuffle(Random());

    startTime = DateTime.now();
    setState(() {});
  }

  void _answer(String selected) {
    final duration =
        DateTime.now().difference(startTime).inMilliseconds / 1000.0;

    int score;
    if (selected != current.correct) {
      score = 0;
    } else if (duration <= 1.5) {
      score = 5;
    } else if (duration <= 5) {
      score = 3;
    } else {
      score = 0;
    }

    print("word=${current.word}, answer=$selected, score=$score");

    _next();
  }

  void _next() {
    if (index == widget.items.length - 1) {
      _finishSession();
    } else {
      index++;
      _loadItem();
    }
  }

  void _finishSession() async {
    final action = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const SessionEndDialog(),
    );

    if (action == "again") {
      setState(() {
        index = 0;
        _loadItem();
      });
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            WordCard(word: current.word),
            const SizedBox(height: 30),

            ...options.map((opt) => OptionButton(
                  text: opt,
                  onTap: () => _answer(opt),
                )),

            const SizedBox(height: 10),
            TextButton(
              onPressed: () => _answer(""),
              child: const Text(
                "我不知道",
                style: TextStyle(fontSize: 18, color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
