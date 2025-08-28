//Example 1: Super In Dart
class Laptop {
  // Method
  void show() {
    print("Laptop show method");
  }
}

class MacBook extends Laptop {
  void show() {
    super.show(); // Calling the show method of the parent class
    print("MacBook show method");
  }
}

//Example 2: Accessing Super Properties In Dart
class Car {
  int noOfSeats = 4;
}

class Tesla extends Car {
  int noOfSeats = 6;

  void display() {
    print("No of seats in Tesla: $noOfSeats");
    print("No of seats in Car: ${super.noOfSeats}");
  }
}

//Example 3: Super With Constructor In Dart
class Employee {
  // Constructor
  Employee(String name, double salary) {
    print("Employee constructor");
    print("Name: $name");
    print("Salary: $salary");
  }
}

class Manager extends Employee {
  // Constructor
  Manager(String name, double salary) : super(name, salary) {
    print("Manager constructor");
  }
}

//Example 4: Super With Named Constructor In Dart
class Employee2 {
  // Named constructor
  Employee2.manager2() {
    print("Employee named constructor");
  }
}

class Manager2 extends Employee2 {
  // Named constructor
  Manager2.manager2() : super.manager2() {
    print("Manager named constructor");
  }
}

//Example 5: Super With Multilevel Inheritance In Dart
class Laptop3 {
  // Method
  void display() {
    print("Laptop display");
  }
}

class MacBook3 extends Laptop3 {
  // Method
  void display() {
    print("MacBook display");
    super.display();
  }
}

class MacBookPro extends MacBook3 {
  // Method
  void display() {
    print("MacBookPro display");
    super.display();
  }
}

// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  // Creating an object of the MacBook class
  MacBook macbook = MacBook();
  macbook.show();

  print("-----------------------------");

  // Example 2:
  var tesla = Tesla();
  tesla.display();

  print("-----------------------------");

  // Example 3:
  Manager manager = Manager("John", 25000.0);

  print("-----------------------------");

  // Example 4:
  Manager2 manager2 = Manager2.manager2();

  print("-----------------------------");

  //Example 5
  var macbookpro = MacBookPro();
  macbookpro.display();

  print("-----------------------------");

}