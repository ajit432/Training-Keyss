class Car {
  // Properties (Instance Variables)
  String brand = "Toyota"; // Default value
  int speed = 0; // Speed starts from 0

  // Method (Function) to display car details
  void display() {
    print("Car Brand: $brand");
    print("Speed: $speed km/h");
   }
}

  void main() {
  Car myCar = Car(); // Creating an object of Car
  myCar.brand = "Honda"; // Assigning a new value
  myCar.speed = 120; // Setting speed
  
  myCar.display(); // Calling method to display car details
}
