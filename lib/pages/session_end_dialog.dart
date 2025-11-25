import 'package:flutter/material.dart';

class SessionEndDialog extends StatelessWidget {
  const SessionEndDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("複習完成！"),
      content: const Text("要再複習一次嗎？"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, "end"),
          child: const Text("結束"),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, "again"),
          child: const Text("再一次"),
        ),
      ],
    );
  }
}
