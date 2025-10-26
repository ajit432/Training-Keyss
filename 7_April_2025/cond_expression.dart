void main(){
  var a= 3;
  (a>1)? print("True") : print("False");

  // var b = true;
  var b = null;
  var c = 3;
  var temp = b ?? c;
  print(temp);
}