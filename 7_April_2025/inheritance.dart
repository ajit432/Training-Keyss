class Vehicle{
  String name = "Car";
  void displayname(){
    print("the Parent content $name ");
  }
}

class Bike extends Vehicle{
  String type = "Bike";
  void displaytype(){
    print("the Child content $type ");
  }
}

void main(){
  Bike obj = Bike();
  obj.displayname();
  obj.displaytype();
}