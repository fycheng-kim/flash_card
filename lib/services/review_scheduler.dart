import '../models/review_item.dart';

class ReviewScheduler {
  /// 給你今日要複習的項目（目前先直接回傳全部）
  List<ReviewItem> getTodayList(List<ReviewItem> all) {
    final newList = List<ReviewItem>.from(all);
    newList.shuffle();
    return newList;
  }
}