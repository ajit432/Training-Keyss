// Calculator class
class Calculator {
   
  int add(int a, int b) {
    return a + b;
  }

  // Method to subtract two numbers
  int subtract(int a, int b) {
    return a - b;
  }

  // Method to multiply two numbers
  int multiply(int a, int b) {
    return a * b;
  }

  // Method to divide two numbers
  double divide(int a, int b) {
    if (b == 0) {
      print('Cannot divide by zero.');
      return 0;
    }
    return a / b;
  }
}

void main() {
  //   object of Calculator
  Calculator calc = Calculator();

  int num1 = 10;
  int num2 = 5;

  print('Addition: ${calc.add(num1, num2)}');        
  print('Subtraction: ${calc.subtract(num1, num2)}'); 
  print('Multiplication: ${calc.multiply(num1, num2)}'); 
  print('Division: ${calc.divide(num1, num2)}');     
}
