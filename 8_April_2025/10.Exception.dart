//! Try and on
// void main(){
//   try{
//   var a=10;
//   var b=0;
//   var c=a~/b;
//   print(c);
//   } on IntegerDivisionByZeroException{
//     print("Not posible");
//   }
// }

//! Try Catch 
 void main(){
  try{
  var a=10;
  var b=0;
  var c=a~/b;
  print(c);
  } catch(e,s){
    print("Not posible :$e");
    print(s);
  }
}