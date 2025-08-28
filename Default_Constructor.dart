//Example 1: Default Constructor In Dart
class Laptop {
  String? brand;
  int? price;

  // Constructor
  Laptop() {
    print("This is a default constructor");
  }
}

//Example 2: Default Constructor In Dart
class Student {
  String? name;
  int? age;
  String? schoolname;
  String? grade;

  // Default Constructor
  Student() {
    print(
        "Constructor called"); // this is for checking the constructor is called or not.
    schoolname = "ABC School";
  }
}

//Display function main
void main() {
  //Ex1
  // Here laptop is object of class Laptop.
  Laptop laptop = Laptop();

  print("-----------------------------");

  //Ex2
  // Here student is object of class Student.
  Student student = Student();
  student.name = "John";
  student.age = 10;
  student.grade = "A";
  print("Name: ${student.name}");
  print("Age: ${student.age}");
  print("School Name: ${student.schoolname}");
  print("Grade: ${student.grade}");

  print("-----------------------------");


}