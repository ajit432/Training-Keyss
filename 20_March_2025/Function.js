document.writeln("Functions")
console.log("Functions");

function greet1() {
    console.log("Hello, World! greet1");
  }
  greet1();
//! Function Expression
let greet2 = function() {
    console.log("Hello, World! greet2");
  };
  greet2();  // Outputs: "Hello, World!"
  
//   Arrow Function (ES6+ Syntax) 
const greet3 = () => {
    console.log("Hello, World! greet3");
  };
  
  greet3();



//   Function with Parameters 
function greet4(name) {
    console.log("Hello, " + name + "!greet4 ");
  }
  
  greet4("Alice");  // Outputs: "Hello, Alice!"
  

//   Function with Return Value
function add(a, b) {
    return a + b;
  }
  
  let result = add(3, 4);
  console.log(result);  // Outputs: 7

  
//   scope of variable
let globalVar = "I am global";  // Global variable

function outer() {
  let outerVar = "I am outer";  // Outer variable

  function inner() {
    let innerVar = "I am inner";  // Inner variable
    console.log(innerVar);        // Accessible here
    console.log(outerVar);        // Accessible from outer scope
    console.log(globalVar);       // Accessible from global scope
  }
  
  inner();
}

outer();




// Creating a function:
// Function Declaration: function greet() {...}
// Function Expression: const greet = function() {...}
// Arrow Function: const greet = () => {...}

// Using a function:
// Call a function: greet()
// Pass parameters: greet('Alice')
// Return a value: return a + b

// Scope:
// Global Scope: Accessible anywhere in the code.
// Function Scope: Variables are accessible only within the function.
// Block Scope (ES6): Variables declared with let or const are accessible only within the block they are declared.
// Lexical Scope (Closures): A function remembers the scope in which it was defined.
  
  
