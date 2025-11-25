import 'dart:convert';

import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../models/review_item.dart';
import '../services/csv_importer.dart';
import '../services/review_scheduler.dart';
import 'review_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<ReviewItem> items = [];

  @override
  void initState() {
    super.initState();
    // No need to load from DB anymore
  }

  Future<void> _importCsv() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['csv'],
    );

    if (result != null) {
      String? text;
      if (kIsWeb) {
        final bytes = result.files.single.bytes;
        if (bytes != null) {
          text = utf8.decode(bytes);
        }
      } else {
        final path = result.files.single.path;
        if (path != null) {
          final file = File(path);
          text = await file.readAsString();
        }
      }

      if (text != null && text.trim().isNotEmpty) {
        final importer = CsvImporter();
        final importedItems = importer.importFromCsv(text);

        if (importedItems.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("匯入失敗，請檢查檔案格式")),
          );
          return;
        }

        setState(() {
          items = importedItems;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("無法讀取檔案或檔案為空")),
        );
      }
    }
  }

  void _startReview() {
    if (items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("請先匯入單字")),
      );
      return;
    }

    final scheduler = ReviewScheduler();
    final todayList = scheduler.getTodayList(items);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReviewPage(items: todayList),
      ),
    );
  }

  void _clearAll() {
    setState(() {
      items = [];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('日文單字複習')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: _startReview,
              child: const Text("開始複習", style: TextStyle(fontSize: 22)),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: _importCsv,
              child: const Text("匯入單字", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: _clearAll,
              child: const Text("清除全部單字", style: TextStyle(color: Colors.red)),
            ),
            const SizedBox(height: 20),
            Text("目前單字數：${items.length}"),
          ],
        ),
      ),
    );
  }
}