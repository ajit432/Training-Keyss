class Cal{
  int add(int a , int b){
    return  a+b ;
  }
  int sub(int a , int b){
    return  a-b ;
  }
}

class Cal2 extends Cal{
  int mul(int a, int b){
    return a*b;
  }

  double div(int a, int b){
    return a/b;
  }
}

void main(){
  Cal2 obj = Cal2();
  int num1 = 12;
  int num2 = 4;
  print("The no. is $num1 , $num2");
  print('Addition: ${obj.add(num1, num2)}'); 
  print('Subtration: ${obj.sub(num1, num2)}'); 
  print('Multiplication: ${obj.mul(num1, num2)}'); 
  print('Division: ${obj.div(num1, num2)}'); 
}