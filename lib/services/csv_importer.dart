import 'dart:convert';

import '../models/review_item.dart';
import 'logger_service.dart';

class CsvImporter {
  List<ReviewItem> importFromCsv(String text) {
    final logger = LoggerService().logger;

    final lines = LineSplitter.split(text);
    logger.i('--- CSV Import ---');
    logger.i('Lines found: ${lines.length}');
    final items = <ReviewItem>[];

    for (final line in lines) {
      logger.i('Line: "$line"');
      final parts = line.split(',');
      logger.i('Parts: $parts');
      if (parts.length >= 2) {
        items.add(ReviewItem(
          word: parts[0],
          correct: parts[1],
        ));
      }
    }

    logger.i('Items imported: ${items.length}');
    logger.i('--- End CSV Import ---');
    return items;
  }
}