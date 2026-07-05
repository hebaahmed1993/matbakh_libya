import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/get_wheel_winner.dart';

// 1. الـ Provider الخاص بالـ UseCase (سليم كما هو)
final getWheelWinnerProvider = Provider<GetWheelWinner>((ref) {
  return const GetWheelWinner();
});

// 2. البديل الحديث والآمن لـ StateProvider باستخدام Notifier عادي
final dailyWheelSelectionProvider = NotifierProvider<DailyWheelSelectionNotifier, int>(
  DailyWheelSelectionNotifier.new,
);

class DailyWheelSelectionNotifier extends Notifier<int> {
  @override
  int build() => 0; // القيمة الابتدائية للـ Index

  // دالة لتحديث الـ Index الفائز
  void updateIndex(int nextIndex) {
    state = nextIndex;
  }
}