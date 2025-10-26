  // 4 type of function 
void main(){
add();
sub(10,20);
print(mul());
print(sqr(4));
}
 // 1. No Argument and no retun type 
  void add(){
    int a=10;
    int b=10;
    print(a+b);
  }
 // 2. With Argument and no retun type 
 void sub( int a , int b){
     print(a-b);
  }
  // 3. No Argument and with retun type 
  int mul(){
    int a=4;
    int b=5;
    return a*b;
  }
// 4. With Argument and with retun type 
int sqr(int a){
  return a*a;
}
