// HTML Example:
// <!DOCTYPE html>
// <html>
//   <head>
//     <title>My Web Page</title>
//   </head>
//   <body>
//     <h1>Welcome to my web page</h1>
//     <p>This is a paragraph.</p>
//   </body>
// </html>
// DOM Tree Structure:
// Document
//  ├── html
//  │    ├── head
//  │    │    └── title ("My Web Page")
//  │    └── body
//  │         ├── h1 ("Welcome to my web page")
//  │         └── p ("This is a paragraph.")

//! querySelector
let x = document.querySelector('.heading')
console.log(x);
let y = document.querySelector('#second')
console.log(y);
// !querySelectorAll
let items = document.querySelectorAll('.item');
console.log(items); // tike gives node list



// ! querySelectorAll  example
// Using querySelector() to get the first .item
let firstItem = document.querySelector('.item1');
console.log(firstItem); // Logs: <p class="item">First item</p>
console.log("+++++++++++++++++++=");


// Using querySelectorAll() to get all .item elements
let allItems = document.querySelectorAll('.item1');
console.log(allItems);  // Logs a NodeList of <p> elements with class 'item'
console.log("+++++++++++++++++++=");

// Looping through the NodeList returned by querySelectorAll()
allItems.forEach(function(item1) {
  console.log(item1.textContent);  // Logs: "First item", "Second item", "Third item"
});



// !end   


