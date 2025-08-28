//Example 1: Parameterized Constructor In Dart
class Student {
  String? name;
  int? age;
  int? rollNumber;
  // Constructor
  Student(this.name, this.age, this.rollNumber);
}

//Example 2: Parameterized Constructor With Named Parameters In Dart
class Student2 {
  String? name;
  int? age;
  int? rollNumber;

  // Constructor
  Student2({String? name, int? age, int? rollNumber}) {
    this.name = name;
    this.age = age;
    this.rollNumber = rollNumber;
  }
}

//Example 3: Parameterized Constructor With Default Values In Dart
class Student3 {
  String? name;
  int? age;

  // Constructor
  Student3({String? name = "John", int? age = 0}) {
    this.name = name;
    this.age = age;
  }
}

//Display function main

void main() {
  //Ex1
  // Here student is object of class Student.
  Student student = Student("John", 20, 1);
  print("Name: ${student.name}");
  print("Age: ${student.age}");
  print("Roll Number: ${student.rollNumber}");

  print("-----------------------------");

  //Ex2
  // Here student is object of class Student.
  Student2 student2 = Student2(name: "John", age: 20, rollNumber: 1);
  print("Name: ${student.name}");
  print("Age: ${student.age}");
  print("Roll Number: ${student.rollNumber}");

  print("-----------------------------");

  //Ex3
  // Here student is object of class Student.
  Student3 student3 = Student3();
  print("Name: ${student.name}");
  print("Age: ${student.age}");

  print("-----------------------------");
}
