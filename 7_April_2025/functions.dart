void main(){
  print(add(10,30));
  print(sub(10,30));
  mul(10,30);
}

// function with return kw
int add(int a, int b){
  var c = a+b;
  return c;
}
// function with out return kw
 sub(int a, int b){
  var c = a-b;
  return c;
}
// function  with void type
void mul(int a, int b){
  var c = a*b;
  print(c);
}