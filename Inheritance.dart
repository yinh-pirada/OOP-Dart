//Example 1: Inheritance In Dart
class Person {
  // Properties
  String? name;
  int? age;

  // Method
  void display() {
    print("Name: $name");
    print("Age: $age");
  }
}
// Here In student class, we are extending the
// properties and methods of the Person class
class Student extends Person {
  // Fields
  String? schoolName;
  String? schoolAddress;

  // Method
  void displaySchoolInfo() {
    print("School Name: $schoolName");
    print("School Address: $schoolAddress");
  }
}

//Example 2: Inheritance In Dart
class Car {
  String color;
  int year;

  Car(this.color, this.year);

  void start() {
    print("Car started");
  }
}

class Toyota extends Car {
  String model;
  int price;

  Toyota(String color, int year, this.model, this.price) : super(color, year);

  void showDetails() {
    print("Color: $color");
    print("Year: $year");
    print("Model: $model");
    print("Price: $price");
  }
}

//  Example 3: Single Inheritance In Dart
class Car2 {
  // Properties
  String? name;
  double? price;
}

class Tesla extends Car2 {
  // Method to display the values of the properties
  void display() {
    print("Name: ${name}");
    print("Price: ${price}");
  }
}

//Example 4: Multilevel Inheritance In Dart
class Car3 {
// Properties
  String? name;
  double? price;
}

class Tesla2 extends Car3 {
// Method to display the values of the properties
  void display() {
    print("Name: ${name}");
    print("Price: ${price}");
  }
}

class Model3 extends Tesla2 {
// Properties
  String? color;

// Method to display the values of the properties
  void display() {
    super.display();
    print("Color: ${color}");
  }
}

//Example 5: Multilevel Inheritance In Dart
class Person2 {
  // Properties
  String? name;
  int? age;
}

class Doctor extends Person2 {
  // Properties
  List<String>? listofdegrees;
  String? hospitalname;

  // Method to display the values of the properties
  void display() {
    print("Name: ${name}");
    print("Age: ${age}");
    print("List of Degrees: ${listofdegrees}");
    print("Hospital Name: ${hospitalname}");
  }
}

class Specialist extends Doctor {
  // Properties
  String? specialization;

  // Method to display the values of the properties
  void display() {
    super.display();
    print("Specialization: ${specialization}");
  }
}

//Example 6: Hierarchical Inheritance In Dart
class Shape {
  // Properties
  double? diameter1;
  double? diameter2;
}

class Rectangle extends Shape {
  // Method to calculate the area of the rectangle
  double area() {
    return diameter1! * diameter2!;
  }
}

class Triangle extends Shape {
  // Method to calculate the area of the triangle
  double area() {
    return 0.5 * diameter1! * diameter2!;
  }
}

// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  // Creating an object of the Student class
  var student = Student();
  student.name = "John";
  student.age = 20;
  student.schoolName = "ABC School";
  student.schoolAddress = "New York";
  student.display();
  student.displaySchoolInfo();

  print("-----------------------------");

  // Example 2:
  // Create a Toyota object using the constructor
  var toyota = Toyota("Red", 2020, "Camry", 20000);

  toyota.start();
  toyota.showDetails();

  print("-----------------------------");

  // Example 3:
  // Create an object of Tesla class
  Tesla t = new Tesla();
  // setting values to the object
  t.name = "Tesla Model 3";
  t.price = 50000.00;
  // Display the values of the object
  t.display();

  print("-----------------------------");

  // Example 4:
  // Create an object of Model3 class
  Model3 m = new Model3();
  // setting values to the object
  m.name = "Tesla Model 3";
  m.price = 50000.00;
  m.color = "Red";
  // Display the values of the object
  m.display();

  print("-----------------------------");

  //Example 5
  // Create an object of Specialist class
  Specialist s = new Specialist();
  // setting values to the object
  s.name = "John";
  s.age = 30;
  s.listofdegrees = ["MBBS", "MD"];
  s.hospitalname = "ABC Hospital";
  s.specialization = "Cardiologist";
  // Display the values of the object
  s.display();

  print("-----------------------------");

  //Example6
  // Create an object of Rectangle class
  Rectangle r = new Rectangle();
  // setting values to the object
  r.diameter1 = 10.0;
  r.diameter2 = 20.0;
  // Display the area of the rectangle
  print("Area of the rectangle: ${r.area()}");

}

