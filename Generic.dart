//Example 1: Without Using Generics
// Without Generics
// Creating a class for int
class IntData {
  int data;
  IntData(this.data);
}

// Creating a class for double
class DoubleData {
  double data;
  DoubleData(this.data);
}

//Example 2: Using Generics
// Using Generics
class Data3<T> {
  T data3;
  Data3(this.data3);
}

//Example 3: Generic Method With Multiple Parameters
// Define generic method
T genericMethod<T, U>(T value1, U value2) {
  return value1;
}

//Example 4: Generic Class With Restriction
// Define generic class with bounded type
class Data2<A extends num> {
  A data2;
  Data2(this.data2);
}

//Example 5: Generic Method With Restriction
// Define generic method
double getAverage<T extends num>(T value1, T value2) {
  return (value1 + value2) / 2;
}

//Example 6: Generic Class In Dart
// abstract class Shape
abstract class Shape {
  // abstract method area
  double get area;
}

// class Circle which implements Shape
class Circle implements Shape {
  // field radius
  final double radius;
  // constructor
  Circle(this.radius);

  // implementation of area method
  @override
  double get area => 3.14 * radius * radius;
}
// class Rectangle which implements Shape
class Rectangle implements Shape {
  // fields width and height
  final double width;
  final double height;
  // constructor
  Rectangle(this.width, this.height);

  // implementation of area method
  @override
  double get area => width * height;
}

// Generic class Region
class Region<T extends Shape> {
  // field shapes
  List<T> shapes;
  // constructor
  Region({required this.shapes});

  // method totalArea
  double get totalArea {
    double total = 0;
    shapes.forEach((shape) {
      total += shape.area;
    });
    return total;
  }
}


// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  // Create an object of IntData class
  IntData intData = IntData(10);
  DoubleData doubleData = DoubleData(10.5);

  // Print the data
  print("IntData: ${intData.data}");
  print("DoubleData: ${doubleData.data}");

  print("-----------------------------");

  // Example 2:
  // create an object of type int and double
  Data3<int> intData3 = Data3<int>(10);
  Data3<double> doubleData3 = Data3<double>(10.5);

  // print the data
  print("IntData: ${intData.data}");
  print("DoubleData: ${doubleData.data}");

  print("-----------------------------");

  // Example 3:
  // call the generic method
  print(genericMethod<int, String>(10, "Hello"));
  print(genericMethod<String, int>("Hello", 10));

  print("-----------------------------");

  // Example 4:
  // create an object of type int and double
  Data2<int> intData2 = Data2<int>(10);
  Data2<double> doubleData2 = Data2<double>(10.5);
  // print the data
  print("IntData: ${intData2.data2}");
  print("DoubleData: ${doubleData2.data2}");
  // Not Possible
  // Data<String> stringData = Data<String>("Hello");

  print("-----------------------------");

  //Example 5
  // call the generic method
  print("Average of int: ${getAverage<int>(10, 20)}");
  print("Average of double: ${getAverage<double>(10.5, 20.5)}");

  print("-----------------------------");

  //Example 6
  // create objects of Circle and Rectangle
  var circle = Circle(10);
  var rectangle = Rectangle(10, 20);
  // create a list of Shape objects
  var region = Region(shapes: [circle, rectangle]);
  // print the total area
  print("Total Area of Region: ${region.totalArea}");
}

