class Exam {
String subjectName;
DateTime dateTime;
List<String> rooms;

Exam({
  required this.subjectName,
  required this.dateTime,
  required this.rooms
});

bool get isPast => dateTime.isBefore(DateTime.now());
}