void main() {
  print("1.for Loop");
  for (int i = 1; i <= 5; i++) {
  print(i);   
  }

  print("-------------------------------------------------");
  print("2.forEach Loop"); 
  List<String> fruits = ['Apple', 'Banana', 'Cherry'];
  fruits.forEach((fruit) {
    print(fruit);   
  });
  print("-------------------------------------------------");
  print("2.forin Loop");  
  List<String> fruitss = ['Apple', 'Banana', 'Orange'];
  for (var fruit in fruitss) {
    print("For-in Loop: $fruit");
  }
print("-------------------------------------------------");
  print("3.while Loop"); 
    int i = 1;
  while (i <= 5) {
    print(i);  
    i++;   
  }

print("-------------------------------------------------");
  print("4.do-while Loop");
  int j = 10;
  do {
    print(j,);   
    j++; 
  } while (j <= 15);



}
