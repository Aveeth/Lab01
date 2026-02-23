import 'course.dart';

class StudentRecord {
  String studentName;
  List<Course> enrolledCourses = [];

  // Constructor
  StudentRecord(this.studentName);

  // Getter for total credits
  int get totalCredits {
    return enrolledCourses.fold(
        0, (total, course) => total + course.creditHours);
  }

  // Enroll method
  void enroll(Course course) {
    enrolledCourses.add(course);
  }

  // Print transcript
  void printTranscript() {
    print("=== Transcript: $studentName ===");

    for (var course in enrolledCourses) {
      print(course.describe());
    }

    print("Total Credits: $totalCredits");
  }
}