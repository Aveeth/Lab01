import 'course.dart';
import 'student_record.dart';

/// =============================
/// PART A — TYPES & FUNCTIONS
/// =============================

// formatStudent using arrow syntax
String formatStudent(String name, int age, double gpa) =>
    "$name | Age: $age | GPA: $gpa";

// gradeLabel function
String gradeLabel(double score) {
  if (score >= 90) {
    return "A";
  } else if (score >= 80) {
    return "B";
  } else if (score >= 70) {
    return "C";
  } else if (score >= 60) {
    return "D";
  } else {
    return "F";
  }
}

// topStudents filter function
List<String> topStudents(Map<String, double> grades) {
  return grades.entries
      .where((entry) => entry.value >= 3.5)
      .map((entry) => entry.key)
      .toList();
}

void main() {
  /// Declare Variables
  String name = "Humure Benon";
  int age = 22;
  double gpa = 3.85;
  bool isEnrolled = true;
  String? middleName = null;

  print("Student Info:");
  print(formatStudent(name, age, gpa));
  print("Grade Label: ${gradeLabel(92)}");

  /// =============================
  /// PART B — COLLECTIONS
  /// =============================

  // List of Courses
  List<String> courses = [
    "Flutter Development",
    "Database Systems",
    "Networks",
    "Algorithms",
    "OOP"
  ];

  // Map of Student Grades
  Map<String, double> grades = {
    "Alice": 3.9,
    "Bob": 3.2,
    "Carol": 3.7,
  };

  print("Top Students: ${topStudents(grades)}");

  /// =============================
  /// PART C — OOP
  /// =============================

  // Create Course objects
  Course math = Course("Mathematics", 3, "Dr. Smith");

  Course history = Course.elective(
    name: "History of Art",
  );

  Course programming = Course.elective(
    name: "Computer Science",
    creditHours: 4,
    lecturer: "Dr. Johnson",
  );

  // Create StudentRecord
  StudentRecord student = StudentRecord(name);

  // Enroll courses
  student.enroll(math);
  student.enroll(history);
  student.enroll(programming);

  // Print transcript
  student.printTranscript();
}