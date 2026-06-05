class MealBookingModel {
  String userId;
  String date;
  bool breakfast;
  bool lunch;
  bool dinner;

  MealBookingModel({
    required this.userId,
    required this.date,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  Map<String, dynamic> toMap() {
    return {
      "userId": userId,
      "date": date,
      "breakfast": breakfast,
      "lunch": lunch,
      "dinner": dinner,
    };
  }

  factory MealBookingModel.fromMap(Map<String, dynamic> map) {
    return MealBookingModel(
      userId: map['userId'],
      date: map['date'],
      breakfast: map['breakfast'],
      lunch: map['lunch'],
      dinner: map['dinner'],
    );
  }
}
