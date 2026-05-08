class StreakModel {
  final int currentDay;
  final int bonusDay;
  final bool todayClaimed;

  const StreakModel({
    required this.currentDay,
    required this.bonusDay,
    required this.todayClaimed,
  });

  int get remainingDays =>
      (bonusDay - currentDay).clamp(0, bonusDay).toInt();
  double get progress =>
      (currentDay / bonusDay).clamp(0.0, 1.0).toDouble();

  StreakModel copyWith({int? currentDay, int? bonusDay, bool? todayClaimed}) {
    return StreakModel(
      currentDay: currentDay ?? this.currentDay,
      bonusDay: bonusDay ?? this.bonusDay,
      todayClaimed: todayClaimed ?? this.todayClaimed,
    );
  }
}
