// Parent class
class Animal {
  String name = "Unknown"; // Predefined variable

  void makeSound() {
    print("Animal makes a sound");
  }
}

// Child class that inherits from Animal
class Dog extends Animal {
  // Overriding the method
  @override
  void makeSound() {
    print("Dog barks");
  }
}

void main() {
  print("Example 1");
  Dog myDog = Dog(); // Creating an object of Dog
  myDog.name = "Buddy"; // Using inherited variable
  print(myDog.name); // Output: Buddy
  myDog.makeSound(); // Output: Dog barks
}
