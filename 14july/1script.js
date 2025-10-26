// Introduction
// Fundamentals of JavaScript
//! Arrays in JavaScript 
// Objects in JavaScript
// Functions and return
// Asynchronous JavaScript coding





var arr = [1,2,2,2,23,4,5,6];
console.log(`The length of arry is ${arr.length}`);


console.log("forEach");
arr.forEach(function(val){
    console.log(val + " hii");
})

// What is .forEach()?
//! .forEach() is used to loop through each item in an array.
// It does not return a new array.
// It’s mainly used to perform side effects like console.log(), updating DOM, sending network requests, etc.
console.log("------------------------------------");
console.log("Map");
var newArr = arr.map(function(val){
    return val*2;
})
console.log("Original Array:", arr);  // [1, 2, 3, 4, 5]
console.log("Mapped Array:", newArr); // [2, 4, 6, 8, 10]

// 📘 What is .map()?
//! .map() is an array method in JavaScript.
// It returns a new array where each item is the result of a function applied to the original item.
// It does not modify the original array.
console.log("------------------------------------");
console.log("filter");
var newArrfilter = arr.filter(function(val){
    if (val > 3) {
        return true;
    } else {
        return false;
    }
})

console.log("Original Array:", arr);  // [1, 2, 3, 4, 5]
console.log("filter Array:", newArrfilter);  

//  What is .filter()?
//! .filter() creates a new array.
// It includes only the elements that match the condition you give.
// It does not change the original array.

console.log("------------------------------------");
console.log("find");

var newArrFind = arr.find(function(val){
    if (val === 2 ){return true}
    else {return false}
})
console.log("Original Array:", arr);  // [1, 2, 3, 4, 5]
console.log("newArrFind Array:", newArrFind);  

// What is .find()?
//! .find() returns the first element in an array that matches a condition.
// If no match is found, it returns undefined.
// It does not modify the original array.
 
console.log('-----------------------');
console.log("IndexOf");
const index = arr.indexOf(2);

console.log("Index of 2 is:", index);  

// What is .indexOf()?
//? array.indexOf(searchValue, fromIndex);
//! .indexOf() returns the index (position) of the first occurrence of a value in an array.
// If the value is not found, it returns -1.
// It is case-sensitive (for strings).
// Works on primitive values (like numbers, strings) — not objects.

//todo Real-life Example: Search in a list of names
const names = ['Ajit', 'Ravi', 'Sonu'];
console.log(names.indexOf('Ravi'));  // 1
console.log(names.indexOf('Vijay')); // -1 (not found)
console.log('---------------------------------------------------------');



//!Functions and return
function abcd(a,v,b ) {}
console.log(`The length of function abc  is ${abcd.length}`);


function xyz() {
    return "Ajit" ; 
}



var call = xyz();
console.log(call);
