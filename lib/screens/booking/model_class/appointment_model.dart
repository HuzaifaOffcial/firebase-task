// appointment_model.dart
class Appointment {
  final String doctorName;
  final String relation;
  final String gender;
  final String age;
  final String problem;
  final String day; // This will store only the date like "15 Oct"
  final String time;
  final DateTime timestamp;

  Appointment({
    required this.doctorName,
    required this.relation,
    required this.gender,
    required this.age,
    required this.problem,
    required this.day,
    required this.time,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'doctorName': doctorName,
      'relation': relation,
      'gender': gender,
      'age': age,
      'problem': problem,
      'day': day,
      'time': time,
      'timestamp': timestamp.millisecondsSinceEpoch,
    };
  }

  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      doctorName: map['doctorName'] ?? '',
      relation: map['relation'] ?? 'Self',
      gender: map['gender'] ?? 'Male',
      age: map['age'] ?? '18',
      problem: map['problem'] ?? '',
      day: map['day'] ?? '',
      time: map['time'] ?? '7:00 PM',
      timestamp: DateTime.fromMillisecondsSinceEpoch(map['timestamp'] ?? 0),
    );
  }
}