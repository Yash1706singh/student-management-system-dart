import 'dart:io';

List<Student> students = [];

void main() {
  while (true) {
    print("\n----Welcome To My Student Management System ----");
    print("1. Add Student");
    print("2. View Students");
    print("3. Search Student");
    print("4. Update Marks");
    print("5. Delete Student");
    print("6. Exit");
    print("Enter your choice:");
    int choice = int.parse(stdin.readLineSync()!);
    switch (choice) {
      case 1:
        addStudent();
        break;
      case 2:
        viewStudents();
        break;
      case 3:
        searchStudent();
        break;
      case 4:
        updateStudent();
        break;
      case 5:
        deleteStudent();
        break;
      case 6:
        print("Thank you!");
        return;
      default:
        print("Invalid choice");
    }
  }
}

class Student {
  String name;
  int age;
  double marks;
  int rollno;

  Student({
    required this.name,
    required this.age,
    required this.marks,
    required this.rollno,
  });
}

// Add Student
void addStudent() {
  print("Enter Student Name:");
  String name = stdin.readLineSync()!;
  print("Enter Roll Number:");
  int rollno = int.parse(stdin.readLineSync()!);
  print("Enter Age:");
  int age = int.parse(stdin.readLineSync()!);
  print("Enter Marks:");
  double marks = double.parse(stdin.readLineSync()!);
  Student student = Student(
    name: name,
    age: age,
    marks: marks,
    rollno: rollno,
  );
  students.add(student);
  print("Student Added Successfully ");
}

// View Students

void viewStudents() {
  if (students.isEmpty) {
    print("No students available");
    return;
  }
  for (Student student in students) {
    print("Student Details");
    print("Name: ${student.name}");
    print("Age: ${student.age}");
    print("Marks: ${student.marks}");
    print("Roll No: ${student.rollno}");
  }
}

// Search Student
void searchStudent() {
  print("Enter Roll Number:");
  int roll = int.parse(stdin.readLineSync()!);
  for (Student student in students) {
    if (student.rollno == roll) {
      print("\nStudent Found ");
      print("Name: ${student.name}");
      print("Age: ${student.age}");
      print("Marks: ${student.marks}");
      print("Roll No: ${student.rollno}");
      return;
    }
  }
  print("Student Not Found ");
}

// Update Student
void updateStudent() {
  print("Enter Roll Number:");
  int roll = int.parse(stdin.readLineSync()!);
  for (Student student in students) {
    if (student.rollno == roll) {
      print("Enter new marks:");
      double marks = double.parse(stdin.readLineSync()!);
      student.marks = marks;
      print("Marks Updated Successfully ");
      return;
    }
  }
  print("Student Not Found ");
}

// Delete Student
void deleteStudent() {
  print("Enter Roll Number:");
  int roll = int.parse(stdin.readLineSync()!);
  int oldLength = students.length;
  students.removeWhere(
          (student) => student.rollno == roll
  );
  if (students.length < oldLength) {
    print("Student Deleted Successfully ");
  }
  else {
    print("Student Not Found ");
  }
}