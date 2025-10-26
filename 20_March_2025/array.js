console.log("ARRAY");
document.writeln("Array")

let fruits = ['apple', 'banana', 'orange'];

// Add to the end
fruits.push('grape');
console.log(fruits);  // ['apple', 'banana', 'orange', 'grape']

// Add to the beginning
fruits.unshift('kiwi');
console.log(fruits);  // ['kiwi', 'apple', 'banana', 'orange', 'grape']

// Edit a value
fruits[1] = 'blueberry';
console.log(fruits);  // ['kiwi', 'blueberry', 'banana', 'orange', 'grape']

// Remove from the end
fruits.pop();
console.log(fruits);  // ['kiwi', 'blueberry', 'banana', 'orange']

// Remove from the beginning
fruits.shift();
console.log(fruits);  // ['blueberry', 'banana', 'orange']

// Remove from a specific index
fruits.splice(1, 1);  // Remove 'banana' from index 1
console.log(fruits);  // ['blueberry', 'orange']

// Filter to remove an item
let updatedFruits = fruits.filter(fruit => fruit !== 'orange');
console.log(updatedFruits);  // ['blueberry']

