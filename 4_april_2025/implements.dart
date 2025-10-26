// Defining an interface (abstract class)
abstract class Vehicle {
  void start(); // Abstract method (must be implemented)
}

// Implementing the interface
class Car implements Vehicle {
  @override
  void start() {
    print("Car is starting...");
  }
}

void main() {
  Car myCar = Car(); // Creating object of Car
  myCar.start(); // Output: Car is starting...
}
