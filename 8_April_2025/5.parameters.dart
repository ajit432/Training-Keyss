void main(){
Std('Ajit', 029);//? Reqiured Parameters are mandatory to pass in arguments.
std1('Deep');//? Named Parameters are not mandatory to pass in arguments it retun null
std1('Rasmi',age: 22,roll: 29);//? Named Parameters we can change the order then it also accept
std3("ram" );//? Optional position Parameters 
std4("AJIT", 29);//? DEfault Parameters
}
//! Reqiured Parameters 
void Std(String name , int roll){
  print("The Name Of Student is : $name");
  print("Roll Of the $name is $roll .");
}

// Named Parameters
void std1(var name , {var roll , var age}){
  print("name : $name");
  print("Roll $roll");
  print("Age $age");
}
// Named Parameters with required Keyword
void std2(var name , { required var roll , var age}){
  print("name : $name");
  print("Roll $roll");
  print("Age $age");
}
// Optional position Parameters 
void std3(var name , [var roll , var age]){
  print("name : $name");
  print("Roll $roll");
  print("Age $age");
}
// DEfault Parameters 
void std4(var name, var roll,  {var age = 22}) {
  print("Name: $name");
  print("Roll: $roll");
  print("Age: $age");
}

