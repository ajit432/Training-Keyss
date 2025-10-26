document.writeln("Object In JS")

// 1st create object 

var Car={
    car_name :"Safari",
    brand : "Tata",
    year : 2020
}
console.log(Car.brand);
console.log(Car['car_name']);
console.log(Car.year);
console.log(Car);


// 2nd create object  using new Object() method
let temple = new Object()
temple.rank1 = 'jaga'
temple.rank2 = 'maa'
temple.rank3 = 'siv'
console.log(temple.rank1);
console.log(temple.rank2);
console.log(temple.rank3);
console.log(temple);


// 3rd create object using Function Constructor  

function Khana(palce,item){
    this.palce = palce
    this.item = item
}
let khana1 = new Khana("odisha","PAKHAL")
let khana2 = new Khana("Haryana","Roti")
console.log(khana1.item);
console.log(khana2.item);
console.log(Khana);




// Summary:
// Object Creation: You can create objects using object literals, the new Object() syntax, or constructor functions.
// Reading: Access values using dot notation or bracket notation.
// Modifying: You can modify properties by reassigning them using either notation.
// Deleting: Use the delete operator to remove a property from an object.
// Checking: Use the in operator or hasOwnProperty() to check if a property exists.

// eg 
// Create an object
let user = {
    name: 'Sam',
    age: 28,
    country: 'USA'
  };
  
  // Read values
  console.log(user.name);   // 'Sam'
  console.log(user['age']); // 28
  
  // Modify values
  user.age = 29;//Dot Notation
  console.log(user.age);    // 29
  person['name'] = "Ajit"; //Bracket Notation
  console.log(person['name']);  // Ajit

  
  // Delete a property
  delete user.country;
  console.log(user.country); // undefined
  
  // Check if a property exists
  console.log('name' in user); // true
  console.log(user.hasOwnProperty('country')); // false
  







