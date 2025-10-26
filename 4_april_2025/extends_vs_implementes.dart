// Example Use Cases
// ✅ Use Case of extends:
// 🔹 Scenario: A Car is a type of Vehicle that already has common functionality.

// Parent class
class Vehicle {
  void move() {
    print("The vehicle is moving");
  }
}

// Car inherits from Vehicle
class Car extends Vehicle {
  void honk() {
    print("Car horn: Beep! Beep!");
  }
}
/*
void main() {
  Car myCar = Car();
  myCar.move(); // Output: The vehicle is moving (inherited)
  myCar.honk(); // Output: Car horn: Beep! Beep!
} */
// Why Use extends Here?
// ✅ Reusability: Car reuses the move() method from Vehicle.
// ✅ Specialization: Car adds extra functionality (honk()).
//! --------------------------------------------------------------------------------------------

// ✅ Use Case of implements:
// 🔹 Scenario: A Car can have different features (electric and fuel-powered), so it should implement both behaviors.

// Defining interfaces (abstract classes)
abstract class Electric {
  void charge(); // Must be implemented
}

abstract class FuelPowered {
  void refuel(); // Must be implemented
}

// Car implements both interfaces
class HybridCar implements Electric, FuelPowered {
  @override
  void charge() {
    print("Charging the electric battery...");
  }

  @override
  void refuel() {
    print("Filling up the gas tank...");
  }
}

void main() {
  HybridCar myCar = HybridCar();
  myCar.charge(); // Output: Charging the electric battery...
  myCar.refuel(); // Output: Filling up the gas tank...
}


// Why Use implements Here?
// ✅ Multiple Behaviors: HybridCar gets both electric and fuel-powered features.
// ✅ Flexibility: Any class implementing Electric or FuelPowered must provide its own implementation.