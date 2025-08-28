//Example 1: Declaring A Class In Dart
class Animal {
  String? name;
  int? numberOfLegs;
  int? lifeSpan;

  void display() {
    print("Animal name: $name.");
    print("Number of Legs: $numberOfLegs.");
    print("Life Span: $lifeSpan.");
  }
}

//Example 2: Declaring A Person Class In Dart
class Person {
  String? name;
  String? phone;
  bool? isMarried;
  int? age;

  void displayInfo() {
    print("Person name: $name.");
    print("Phone number: $phone.");
    print("Married: $isMarried.");
    print("Age: $age.");
  }
}

//Example 3: Declaring Area Class In Dart
class Area {
  double? length;
  double? breadth;

  double calculateArea() {
    return length! * breadth!;
  }
}

//Example 4: Declaring A Student Class In Dart
class Student {
  String? name;
  int? age;
  int? grade;

  void displayInfo() {
    print("Student name: $name.");
    print("Student age: $age.");
    print("Student grade: $grade.");
  }
}

// ================== MAIN FUNCTION ==================
void main() {
  // Example 1: Animal
  var dog = Animal();
  dog.name = "Dog";
  dog.numberOfLegs = 4;
  dog.lifeSpan = 12;
  dog.display();

  print("-----------------------------");

  // Example 2: Person
  var person = Person();
  person.name = "Alice";
  person.phone = "123456789";
  person.isMarried = false;
  person.age = 25;
  person.displayInfo();

  print("-----------------------------");

  // Example 3: Area
  var rect = Area();
  rect.length = 10.5;
  rect.breadth = 5.5;
  print("Area of rectangle: ${rect.calculateArea()}");

  print("-----------------------------");

  // Example 4: Student
  var student = Student();
  student.name = "Bob";
  student.age = 20;
  student.grade = 12;
  student.displayInfo();
}
