//Example 1: Without Factory Constructor
class Area {
  final int length;
  final int breadth;
  final int area;

  // Initializer list
  const Area(this.length, this.breadth) : area = length * breadth;
}

// Example 2: Area using Factory constructor
class AreaFactory {
  final int length;
  final int breadth;
  final int area;

  // Private constructor
  const AreaFactory._internal(this.length, this.breadth)
      : area = length * breadth;

  // Factory constructor
  factory AreaFactory(int length, int breadth) {
    if (length < 0 || breadth < 0) {
      throw Exception("Length and breadth must be positive");
    }
    // redirect to private constructor
    return AreaFactory._internal(length, breadth);
  }
}

//Example 3: Factory Constructor In Dart
class Person {
  String firstName;
  String lastName;

  // constructor
  Person(this.firstName, this.lastName);

  // factory constructor Person.fromMap
  factory Person.fromMap(Map<String, Object> map) {
    final firstName = map['firstName'] as String;
    final lastName = map['lastName'] as String;
    return Person(firstName, lastName);
  }
}

//Example 4: Factory Constructor In Dart
// enum ShapeType
enum ShapeType { circle, rectangle }

// abstract class Shape
abstract class Shape {
  // factory constructor
  factory Shape(ShapeType type) {
    switch (type) {
      case ShapeType.circle:
        return Circle();
      case ShapeType.rectangle:
        return Rectangle();
      default:
        throw 'Invalid shape type';
    }
  }
  // method
  void draw();
}

class Circle implements Shape {
  // implement draw method
  @override
  void draw() {
    print('Drawing circle');
  }
}

class Rectangle implements Shape {
  // implement draw method
  @override
  void draw() {
    print('Drawing rectangle');
  }
}

//Example 5: Factory Constructor In Dart
class Person2 {
  // final fields
  final String name;

  // private constructor
  Person2._internal(this.name);

  // static _cache field
  static final Map<String, Person2> _cache = <String, Person2>{};

  // factory constructor
  factory Person2(String name) {
    if (_cache.containsKey(name)) {
      return _cache[name]!;
    } else {
      final person = Person2._internal(name);
      _cache[name] = person;
      return person;
    }
  }
}

//Example 6: Singleton Using Factory Constructor
// Singleton using dart factory
class Singleton {
  // static variable
  static final Singleton _instance = Singleton._internal();

// factory constructor
  factory Singleton() {
    return _instance;
  }
  // private constructor
  Singleton._internal();
}

// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  Area area = Area(10, 20);
  print("Area is: ${area.area}");

  // notice that here is a negative value
  Area area2 = Area(-10, 20);
  print("Area is: ${area2.area}");

  print("-----------------------------");

  // Example 2:
  // This works
  AreaFactory f1 = AreaFactory(10, 20);
  print("Area is: ${f1.area}");

  try {
    AreaFactory f2 = AreaFactory(-10, 20);
    print("Area is: ${f2.area}");
  } catch (e) {
    print("Error: $e");
  }

  print("-----------------------------");

  // Example 3:
  // create a person object
  final person = Person('John', 'Doe');

  // create a person object from map
  final person2 = Person.fromMap({'firstName': 'Harry', 'lastName': 'Potter'});

  // print first and last name
  print("From normal constructor: ${person.firstName} ${person.lastName}");
  print("From factory constructor: ${person2.firstName} ${person2.lastName}");

  print("-----------------------------");

  // Example 4:
  // create Shape object
  Shape shape = Shape(ShapeType.circle);
  Shape shape2 = Shape(ShapeType.rectangle);
  shape.draw();
  shape2.draw();

  print("-----------------------------");

  // Example 5:
  final person1 = Person2('John');
  final person4 = Person2('Harry');
  final person3 = Person2('John');

  // hashcode of person1 and person3 are same
  print("Person1 name is : ${person1.name} with hashcode ${person1.hashCode}");
  print("Person2 name is : ${person4.name} with hashcode ${person2.hashCode}");
  print("Person3 name is : ${person3.name} with hashcode ${person3.hashCode}");

  print("-----------------------------");

  //Example 6
  Singleton obj1 = Singleton();
  Singleton obj2 = Singleton();
  print(obj1.hashCode);
  print(obj2.hashCode);

  print("-----------------------------");

}