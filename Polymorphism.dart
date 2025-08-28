//Example 1: Polymorphism By Method Overriding In Dart
class Animal {
  void eat() {
    print("Animal is eating");
  }
}

class Dog extends Animal {
  @override
  void eat() {
    print("Dog is eating");
  }
}

//Example 2: Polymorphism By Method Overriding In Dart
class Vehicle {
  void run() {
    print("Vehicle is running");
  }
}

class Bus extends Vehicle {
  @override
  void run() {
    print("Bus is running");
  }
}

//Example 3: Polymorphism By Method Overriding In Dart
class Car{
  void power(){
    print("It runs on petrol.");
  }
}

class Honda extends Car{

}
class Tesla extends Car{
  @override
  void power(){
    print("It runs on electricity.");
  }
}

//Example 4: Polymorphism By Method Overriding In Dart
class Employee{
  void salary(){
    print("Employee salary is \$1000.");
  }
}

class Manager extends Employee{
  @override
  void salary(){
    print("Manager salary is \$2000.");
  }
}

class Developer extends Employee{
  @override
  void salary(){
    print("Developer salary is \$3000.");
  }
}



// ================== MAIN FUNCTION ==================
void main() {
// Example 1:
  Animal animal = Animal();
  animal.eat();

  Dog dog = Dog();
  dog.eat();

print("-----------------------------");

// Example 2:
  Vehicle vehicle = Vehicle();
  vehicle.run();

  Bus bus = Bus();
  bus.run();

print("-----------------------------");

// Example 3:
  Honda honda=Honda();
  Tesla tesla=Tesla();

  honda.power();
  tesla.power();

print("-----------------------------");

// Example 4:
  Manager manager=Manager();
  Developer developer=Developer();

  manager.salary();
  developer.salary();

print("-----------------------------");

}