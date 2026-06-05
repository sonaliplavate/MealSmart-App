class BillModel {
  String userId;
  int breakfast;
  int lunch;
  int dinner;

  BillModel({
    required this.userId,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  int get total => (breakfast * 30) + (lunch * 80) + (dinner * 70);
}
