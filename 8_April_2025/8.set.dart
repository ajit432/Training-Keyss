void main(){
  var set1 = {1,2,3,4,'ajit'};
  print(set1);
  set1.add("deep");
  print(set1);
  set1.addAll(["jyoti",10,"eatm"]);
  print(set1);
  set1.remove('eatm');
  print(set1);
  print(set1.length);
  print(set1.runtimeType);
}