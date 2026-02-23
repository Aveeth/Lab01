class Course {
  String name;
  int creditHours;
  String lecturer;

  // Standard constructor
  Course(this.name, this.creditHours, this.lecturer);

  // Named constructor for elective
  Course.elective({
    required this.name,
    this.creditHours = 2,
    this.lecturer = "TBD",
  });

  String describe() {
    return "COURSE: $name | $creditHours credits | Taught by: $lecturer";
  }
}