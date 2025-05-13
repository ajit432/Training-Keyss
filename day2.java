//! Date- 4/3/2025
//! TASK1
//! "What is OOP, read in detail about OOP concept like data hiding, encapsulation, abstraction, inheritance etc" (5HOUR)

//! What is OOP
// object-oriented programming is about creating objects that contain both data and methods.
// or//
// OOPs in Java helps in organizing code in a more modular and reusable way

//! Java - What are Classes and Objects?
// class      objects     
// Fruit	      Apple, Banana, Mango
// 1.So, a class is a template for objects, and an object is an instance of a class.
// 2.When the individual objects are created, they inherit all the variables and methods from the class.

//? ******************************************************************************************************************
//! Create a Class
// 1.To create a class, use the keyword class.

// public class Main {
//   int x = 5;
// }

// eg.1
//? --------------------------------------------
//  class Main{
//      public static void main(String[] args){
//          int x = 5;
//      System.out.println(x);
//      car c = new car();
//      System.out.println(c.comapnty);
//      }
//  } 
//  class car{
//     String comapnty = "toyota";
//  }

//?  op=
// 5
// toyota
//? --------------------------------------------

//? ***********************************************************************************************************************************************************************************************************************************************************************************************************************

//! Create An Object:
// 1.In Java, an object is created from a class. We have already created the class named Main, so now we can use this to create objects.
// 2.To create an object of Main, specify the class name, followed by the object name, and use the keyword new:
// syntax = Class_name variable_name = new Class_name()

// eg2
//? --------------------------------------------
// public class Main {
//   int x = 5;

//   public static void main(String[] args) {
//     Main myObj = new Main();
//     System.out.println(myObj.x);
//   }
// }
//? --------------------------------------------
// ***********************************************************************************************************************************************************************************************************************************************************************************************************************read in detail about OOP concept like data hiding, encapsulation, abstraction, inheritance etc
// ==================================================================

//todo 1.Encapsulation ===========================================================
// ----------------
// 1. It is about bundling the data (variables) and methods (functions) that operate on the data into a single unit called a class, while restricting access to some of the class's components. This is done to prevent unauthorized access and modification of the data.

// 2.Data Hiding:

// The idea behind encapsulation is to hide the internal state of an object and protect it from unintended or harmful modifications. This is achieved by making variables private and providing public getter and setter methods to access and modify those variables.
// 3.Public and Private Access Modifiers:

// Private: Restricts access to the variables or methods to within the same class.
// Public: Allows access to the variables or methods from outside the class.
// By using these access modifiers, you can decide what should be accessible to the outside world and what should be hidden.

// 4.Getter and Setter Methods:

// Getter methods are used to access the values of private fields.
// Setter methods are used to modify the values of private fields



// eg-----------
// public class Main{
//  static void mystatic(){
//  System.out.println("Static File Is  THIS"); 
//  }
 
//  public void My_Public(){
//  System.out.println("This IS the Public Method ");
//  }
 
//     public static void main(String[] args){ 
//         mystatic();
//         Main myp = new Main();
//         myp.mystatic(); 
//  }
 
//  }


// eg-2----------------


// class Person {
//     // Private variables, cannot be accessed directly outside this class
//     private String name;
//     private int age;

//     // Public getter method for name
//     public String getName() {
//         return name;
//     }

//     // Public setter method for name
//     public void setName(String name) {
//         this.name = name;
//     }

//     // Public getter method for age
//     public int getAge() {
//         return age;
//     }

//     // Public setter method for age
//     public void setAge(int age) {
//         // Validate the age before setting it
//         if (age > 0 && age < 150) {
//             this.age = age;
//         } else {
//             System.out.println("Invalid age");
//         }
//     }
// }

// public class Main {
//     public static void main(String[] args) {
//         Person person = new Person();

//         // Using setter methods to set values
//         person.setName("Alice");
//         person.setAge(25);

//         // Using getter methods to access values
//         System.out.println("Name: " + person.getName());
//         System.out.println("Age: " + person.getAge());
//     }
// }



// ***********************************************************************************************************************************************************************************************************************************************************************************************************************




// Inheritance
// ---------------

// it is possible to inherit attributes and methods from one class to another. We group the "inheritance concept" into two categories:

// subclass (child) - the class that inherits from another class
// superclass (parent) - the class being inherited from
// To inherit from a class, use the extends keyword.


// eg-----------
//  class Car{
//   void my(){
//   System.out.println("HIIIIIIIIIII");
//   }
//  }



// class Bike extends Car {
// void b(){
// System.out.println("Bikeeeeeeeeeeeeeeeeeeeeeeeeeeeee");
// }
// }

// class Main{
// public static void main(String[] args){
// Bike mycar = new Bike();
// mycar.my();
// mycar.b();
// }
// }

// Types of Inheritance:
// -----------------------
// 1.Single Inheritance: A subclass inherits from one superclass.
 
// class Dog extends Animal { }

// 2. Multilevel Inheritance: A class is derived from another derived class.
 
// class Animal { }
// class Dog extends Animal { }
// class Puppy extends Dog { 
// 3.Hierarchical Inheritance: Multiple subclasses inherit from a single superclass.
// class Animal { }
// class Dog extends Animal { }
// class Cat extends Animal { }


// 4.Hybrid Inheritance: A combination of multiple types of inheritance (not directly supported in Java due to potential ambiguity, but it can be achieved through interfaces)

// ***********************************************************************************************************************************************************************************************************************************************************************************************************************

// Polymorphism
// --------------
// It means "many forms" and allows one entity (like a method or an object) to take many forms.

// Types of Polymorphism in Java:
// 1.Compile-time Polymorphism (also known as Method Overloading)
// 2.Runtime Polymorphism (also known as Method Overriding)

// 1.Compile-time Polymorphism (Method Overloading):
// ---------------------------------------------------
// Method Overloading occurs when multiple methods have the same name but differ in parameters (either in number, type, or both).
// The decision about which method to call is made at compile time.

// eg-------------------------------------------------
// class Calculator {
//     // Method to add two integers
//     int add(int a, int b) {
//         return a + b;
//     }

//     // Method to add three integers (overloaded method)
//     int add(int a, int b, int c) {
//         return a + b + c;
//     }

//     // Method to add two double values (overloaded method)
//     double add(double a, double b) {
//         return a + b;
//     }
// }

// public class Main {
//     public static void main(String[] args) {
//         Calculator calc = new Calculator();
        
//         System.out.println(calc.add(2, 3)); // Calls the add(int, int)
//         System.out.println(calc.add(2, 3, 4)); // Calls the add(int, int, int)
//         System.out.println(calc.add(2.5, 3.5)); // Calls the add(double, double)
//     }
// }

// eg-2====================================

// class Main {
//     public static void main(String[] args) {
//         System.out.println("Try programiz.pro");
//         Calculator cal = new Calculator();
//         System.out.println(cal.Add(2,3));
//         System.out.println(cal.Add(2,3,7));
//     }
// }

// class Calculator{
//     int Add( int  a, int b){
//         int sum = a+b;
//         return sum;
//     }
//     int Add( int  a, int b, int c){
//         int sum = a+b+c;
//      return sum;

//     }
    
// }


//! 2.. Runtime Polymorphism (Method Overriding):
// -----------------------------------------------------
// I. Method Overriding occurs when a subclass provides a specific implementation of a method that is already defined in its superclass.
// ii. The decision about which method to call is made at runtime, based on the object that is being referenced.

// eg==========
// class Animal {
//     // Method in the superclass
//     void sound() {
//         System.out.println("Animal makes a sound");
//     }
// }

// class Dog extends Animal {
//     // Overriding the method in the subclass
//     @Override
//     void sound() {
//         System.out.println("Dog barks");
//     }
// }

// class Cat extends Animal {
//     // Overriding the method in the subclass
//     @Override
//     void sound() {
//         System.out.println("Cat meows");
//     }
// }

// public class Main {
//     public static void main(String[] args) {
//         Animal animal1 = new Dog();  // Animal reference, Dog object
//         Animal animal2 = new Cat();  // Animal reference, Cat object

//         animal1.sound();  // Calls Dog's sound() method
//         animal2.sound();  // Calls Cat's sound() method
//     }
// }



// eg-2================================


// class Main {
//     public static void main(String[] args) {
    
//     Cat mycat =  new Cat();
//     mycat.sound();
//     mycat.Rest();
    
//     Dog mydog =  new Dog();
//  mydog.sound();
//  mydog.Rest();
//     }
// }
// class Animal{
//     public void sound(){
//         System.out.println("Sound like hmmmmmmmmmmmmmmm");
//     }
//    public void Rest(){
//         System.out.println("Sleep");
//     }
// }
// class Cat extends Animal{
    
//     public void sound(){
//         System.out.println("mewowwwwwwwwwwwwwwwwwwwwwww");
//     }
// }
// class Dog extends Animal{
//      @Override
//    public void sound(){
//         System.out.println("BHaooooooooooooooooo");
//     }
// }


// ***********************************************************************************************************************************************************************************************************************************************************************************************************************

//! Abstraction
// =============
//! 1.It can have both abstract methods (without implementation) and concrete methods (with implementation). A subclass must implement the abstract methods of an abstract class unless the subclass is also abstract.

// Syntax of Abstract Class:
// -------------

// abstract class Animal {
//     // Abstract method (does not have a body)
//     abstract void sound();
    
//     // Regular method (with implementation)
//     void sleep() {
//         System.out.println("The animal is sleeping");
//     }
// }



// eg---------------



// class Main {
//     public static void main(String[] args) {
    
//     Cat mycat =  new Cat();
//     mycat.sound();
//     mycat.Rest();
    
//     Dog mydog =  new Dog();
//  mydog.sound();
//  mydog.Rest();
//     }
// }
// abstract class Animal{
//     abstract void sound() ;
    
//    public void Rest(){
//         System.out.println("Sleep");
//     }
// }
// class Cat extends Animal{
//     public void sound(){
//         System.out.println("mewowwwwwwwwwwwwwwwwwwwwwww");
//     }
// }
// class Dog extends Animal{
  
//    public void sound(){
//         System.out.println("BHaooooooooooooooooo");
//     }
// }



// Interfaces
// ------------

// An interface is a reference type in Java, similar to a class, that can contain only constants, method signatures, default methods, static methods, and nested types. Interfaces cannot have instance fields. The methods in interfaces are abstract by default (before Java 8).

// Syntax of Interface:
//  =========
// interface Animal {
//     // Abstract method
//     void sound();

//     // Default method (Java 8+)
//     default void sleep() {
//         System.out.println("The animal is sleeping");
//     }
// }


// eg==========
// class Main {
//     public static void main(String[] args) {
    
//     Cat mycat =  new Cat();
//     mycat.sound();
//     mycat.Rest();
    
//     Dog mydog =  new Dog();
//  mydog.sound();
//  mydog.Rest();
//     }
// }
// interface Animal{
//      abstract void sound();
    
//    default public void Rest(){
//         System.out.println("Sleep");
//     }
// }
// class Cat implements Animal{
//     public void sound(){
//         System.out.println("mewowwwwwwwwwwwwwwwwwwwwwww");
//     }
// }
// class Dog implements Animal{
  
//    public void sound(){
//         System.out.println("BHaooooooooooooooooo");
//     }
// }




// difference between the abstract and interface 

// ***********************************************************************************************************************************************************************************************************************************************************************************************************************

// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
// Task 2 
// ======
// "Why use ""this"" keyword, what is constructor, how can
// overload constructor, create sample code"
// ---------------------------------------------------------------------------------******************-------------------------------------------------------
// "Why use ""this"" keyword
// =========================
// The this keyword in Java is a reference variable that refers to the current instance of the class. It is primarily used within a class to refer to the current object or instance of that class.


// eg=====

// class Main{
//     public static void main (String[] args){
//         Person my = new Person("Ajit");
//         my.Display();
        
//     } 
// }
// class Person{
    
//     private String name;
//     public   Person(String name){
//         this.name = name;
//     }
    
//     public void Display(){
//         System.out.println("Name is :"+ this.name);
//     }
// }



// Constructor in Java?
// ===================
// 1.A constructor in Java is a special method that is used to initialize objects
// 2.Constructors have the same name as the class and do not have a return type (not even void).
// key points--
// Constructor Name: The constructor's name must be the same as the class name.
// No Return Type: Constructors do not have a return type, not even void.
// Initialization: Constructors are used to initialize the instance variables of an object when the object is created.
// Called Automatically: A constructor is automatically called when you create an object of the class using the new keyword.

// Types of Constructors in Java:
// ================================
// 1.Default Constructor (No-argument Constructor):
// ===============================================
// I. A constructor that does not accept any parameters is called a default constructor.
// ii. If you do not explicitly define any constructor in a class, Java provides a default constructor that initializes all instance variables to their default values (e.g., 0 for numbers, null for objects, etc.).

// Default Constructor Syntax:
// class MyClass {
//     int num;
//     String name;

//     // Default constructor (automatically called when an object is created)
//     public MyClass() {
//         // Initialize instance variables
//         num = 0;
//         name = "Default Name";
//     }
// }


// 2.Parameterized Constructor:
// ==============================
// I. A constructor that accepts arguments (parameters) to initialize the instance variables with specific values is called a parameterized constructor.
// ii. This allows you to set initial values for the object at the time of creation.

// Parameterized Constructor Syntax :

// class MyClass {
//     int num;
//     String name;

//     // Parameterized constructor
//     public MyClass(int num, String name) {
//         this.num = num;      // Assigning the passed argument to the instance variable
//         this.name = name;    // Assigning the passed argument to the instance variable
//     }
// }
// eg==========

// class Car {
//     String brand;
//     int year;

//     // Default constructor
//     public Car() {
//         this.brand = "Unknown";
//         this.year = 2000;
//     }

//     // Parameterized constructor
//     public Car(String brand, int year) {
//         this.brand = brand;
//         this.year = year;
//     }

//     public void display() {
//         System.out.println("Car brand: " + brand);
//         System.out.println("Car year: " + year);
//     }
// }

// public class Main {
//     public static void main(String[] args) {
//         // Using the default constructor
//         Car car1 = new Car();
//         car1.display();

//         // Using the parameterized constructor
//         Car car2 = new Car("Toyota", 2023);
//         car2.display();
//     }
// }


// how can overload constructor
// =====================


// You can define multiple constructors in a class with different parameter lists. This is known as constructor overloading. It allows you to create objects in different ways based on the parameters passed.


// eg--------
// class Person {
//     String name;
//     int age;

//     // Constructor with no parameters
//     public Person() {
//         name = "Default Name";
//         age = 0;
//     }

//     // Constructor with one parameter
//     public Person(String name) {
//         this.name = name;
//         age = 25;  // Default age
//     }

//     // Constructor with two parameters
//     public Person(String name, int age) {
//         this.name = name;
//         this.age = age;
//     }

//     public void display() {
//         System.out.println("Name: " + name + ", Age: " + age);
//     }
// }

// public class Main {
//     public static void main(String[] args) {
//         // Creating objects with different constructors
//         Person person1 = new Person(); // Calls default constructor
//         Person person2 = new Person("Alice"); // Calls constructor with 1 parameter
//         Person person3 = new Person("Bob", 30); // Calls constructor with 2 parameters

//         // Displaying object details
//         person1.display();
//         person2.display();
//         person3.display();
//     }
// }

// sample code for constructor overloading
// ===========================================

//  class Main{
//      public static void main(String[]args){
//          System.out.println("HIII");
         
//          Student me = new Student();
//          Student me1 = new Student("Ajit");
//          Student me2 = new Student("Ajit",89);
         
//          me.display();
//          me1.display();
//          me2.display();
         
//      }
// }



// class Student{
//     String name;
//     int age;
    
//     public Student(){
//         name ="default Name";
//         age = 0;
//     }
//     public Student(String name){
//         this.name=name;
//     }
//     public Student(String name , int age){
//         this.name=name;
//         this.age = age;
        
//     }
    
     
//         public void display() {
//         System.out.println("Name: " + name + ", Age: " + age);
//     }
//     }