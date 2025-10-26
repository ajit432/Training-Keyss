  var a = 0;
void main(){
  print("Main Fun $a");
   
  void outer(){
    a= 10;
    print("Outer fun $a");
  }
  outer();
  demo();
}

void demo(){
  a=20;
  print("demo Fun $a");
}