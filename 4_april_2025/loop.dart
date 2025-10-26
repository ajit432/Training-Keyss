void main() {
  print("1.for Loop");
  // Using for loop to print numbers from 1 to 5
  // here i is local scope 
  for (int i = 1; i <= 5; i++) {
    print(i);  // Output: 1 2 3 4 5
  }

  print("-------------------------------------------------");
  print("2.forEach Loop");
  List<String> fruits = ['Apple', 'Banana', 'Cherry'];
  // Using forEach loop to iterate through the list
  fruits.forEach((fruit) {
    print(fruit);  // Output: Apple Banana Cherry
  });

//! Difference Between for and forEach Loop
// Feature	for Loop	forEach Loop
// Usage	Works on any iterable and numbers	Works only on iterables like List, Set, Map
// Index Access	Allows index-based access (list[i])	Does not support index-based access
// Performance	Generally faster	Slightly slower due to function calls
// Flexibility	Can manipulate iteration (e.g., break, continue)	Cannot directly use break or continue

print("-------------------------------------------------");
  print("3.while Loop");// here i is global scope
    int i = 1;
  while (i <= 5) {
    print(i);  // Output: 1 2 3 4 5
    i++;  // Increment i
  }

print("-------------------------------------------------");
  print("4.do-while Loop");
  int j = 10;
  do {
    print(j,);  // Output: 11, 12, 13, 14, 15,
    j++;  // Increment i
  } while (j <= 15);



}
