//Example 1: Inheritance Of Constructor In Dart
class Laptop {
  // Constructor
  Laptop() {
    print("Laptop constructor");
  }
}

class MacBook extends Laptop {
  // Constructor
  MacBook() {
    print("MacBook constructor");
  }
}

//Example 2: Inheritance Of Constructor With Parameters In Dart
class Laptop2 {
  // Constructor
  Laptop2(String name, String color) {
    print("Laptop constructor");
    print("Name: $name");
    print("Color: $color");
  }
}

class MacBook2 extends Laptop2 {
  // Constructor
  MacBook2(String name, String color) : super(name, color) {
    print("MacBook constructor");
  }
}

//Example 3: Inheritance Of Constructor
class Person {
String name;
int age;

// Constructor
Person(this.name, this.age);
}

class Student extends Person {
  int rollNumber;

  // Constructor
  Student(String name, int age, this.rollNumber) : super(name, age);
}

//Example 4: Inheritance Of Constructor With Named Parameters In Dart
class Laptop3 {
  // Constructor
  Laptop3({String? name, String? color}) {
    print("Laptop constructor");
    print("Name: $name");
    print("Color: $color");
  }
}

class MacBook3 extends Laptop3 {
  // Constructor
  MacBook3({String? name, String? color}) : super(name: name, color: color) {
    print("MacBook constructor");
  }
}

//Example 5: Calling Named Constructor Of Parent Class In Dart
class Laptop4 {
  // Default Constructor
  Laptop4() {
    print("Laptop constructor");
  }

  // Named Constructor
  Laptop4.named() {
    print("Laptop named constructor");
  }
}

class MacBook4 extends Laptop4 {
  // Constructor
  MacBook4() : super.named() {
    print("MacBook constructor");
  }
}


// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  var macbook = MacBook();

  print("-----------------------------");

  // Example 2:
  var macbook2 = MacBook2("MacBook Pro", "Silver");

  print("-----------------------------");

  // Example 3:
  var student = Student("John", 20, 1);
  print("Student name: ${student.name}");
  print("Student age: ${student.age}");
  print("Student roll number: ${student.rollNumber}");

  print("-----------------------------");

  // Example 4:
  var macbook3 = MacBook3(name: "MacBook Pro", color: "Silver");

  print("-----------------------------");

  //Example 5
  var macbook4 = MacBook4();

  print("-----------------------------");

}
