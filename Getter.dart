//Example 1: Getter In Dart
class Person {
  // Properties
  String? firstName;
  String? lastName;

  // Constructor
  Person(this.firstName, this.lastName);

  // Getter
  String get fullName => "$firstName $lastName";
}

//Example 2: Getter In Dart
class NoteBook {
  // Private properties
  String? _name;
  double? _prize;

  // Constructor
  NoteBook(this._name, this._prize);

  // Getter method to access private property _name
  String get name => this._name!;

  // Getter method to access private property _prize
  double get price => this._prize!;
}

// Example 3: Getter In Dart With Data Validation
class NoteBook2 {
  // Private properties
  String _name;
  double _price;

  // Constructor
  NoteBook2(this._name, this._price);

  // Getter to access private property _name
  String get name {
    if (_name == "") {
      return "No Name";
    }
    return this._name;
  }

  // Getter for _price
  double get price => this._price;
}

//Example 4: Getter In Dart
class Doctor {
  // Private properties
  String _name;
  int _age;
  String _gender;

  // Constructor
  Doctor(this._name, this._age, this._gender);

  // Getters
  String get name => _name;
  int get age => _age;
  String get gender => _gender;

  // Getter that returns all properties as a Map
  Map<String, dynamic> get map {
    return {
      "name": _name,
      "age": _age,
      "gender": _gender,
    };
  }
}



// ================== MAIN FUNCTION ==================
void main() {
  // Example 1: Animal
  Person p = Person("John", "Doe");
  print(p.fullName);

  print("-----------------------------");

  // Example 2: Person
  // Create an object of NoteBook class
  NoteBook nb = new NoteBook("Dell", 500);
  // Display the values of the object
  print(nb.name);
  print(nb.price);

  print("-----------------------------");

  // Example 3: Area
  // Create an object of NoteBook class
  NoteBook2 nb1 = NoteBook2("Apple", 1000);
  print("First Notebook name: ${nb1.name}");
  print("First Notebook price: ${nb1.price}");

  NoteBook2 nb2 = NoteBook2("", 500);
  print("Second Notebook name: ${nb2.name}");
  print("Second Notebook price: ${nb2.price}");

  print("-----------------------------");

  // Example 4: Student
  // Create an object of Doctor class
  Doctor d = Doctor("John", 41, "Male");

  // Print properties via getters
  print("Doctor's Name: ${d.name}");
  print("Doctor's Age: ${d.age}");
  print("Doctor's Gender: ${d.gender}");

  print("-----------------------------");

  // Print full map
  print(d.map);
}
