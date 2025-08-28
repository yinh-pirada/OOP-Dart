//Example 1: Mixin In Dart
mixin ElectricVariant {
  void electricVariant() {
    print('This is an electric variant');
  }
}

mixin PetrolVariant {
  void petrolVariant() {
    print('This is a petrol variant');
  }
}
// with is used to apply the mixin to the class
class Car with ElectricVariant, PetrolVariant {
  // here we have access of electricVariant() and petrolVariant() methods
}

//Example 2: Mixin In Dart
mixin CanFly {
  void fly() {
    print('I can fly');
  }
}

mixin CanWalk {
  void walk() {
    print('I can walk');
  }
}

class Bird with CanFly, CanWalk {

}

class Human with CanWalk {

}

//Example 3: On Keyword In Mixin In Dart
abstract class Animal {
  // properties
  String name;
  double speed;

  // constructor
  Animal(this.name, this.speed);

  // abstract method
  void run();
}

// mixin CanRun is only used by class that extends Animal
mixin CanRun on Animal {
  // implementation of abstract method
  @override
  void run() => print('$name is Running at speed $speed');
}

class Dog extends Animal with CanRun {
  // constructor
  Dog(String name, double speed) : super(name, speed);
}

// ================== MAIN FUNCTION ==================
void main() {
  // Example 1:
  var car = Car();
  car.electricVariant();
  car.petrolVariant();

  print("-----------------------------");

  // Example 2:
  var bird = Bird();
  bird.fly();
  bird.walk();

  var human = Human();
  human.walk();

  print("-----------------------------");

  // Example 3:
  var dog = Dog('My Dog', 25);
  dog.run();
  // Not Possible
  // class Bird with Animal { }

  print("-----------------------------");

}