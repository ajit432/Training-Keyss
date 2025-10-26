//! Object


var add = 'Odisha';
var obj = {
    name :"Ajit",
    age : 23,
    Phone : 9862500797,
    addresh : add
}

console.log(obj);
Object.freeze(obj); //?Makes the object immutable (cannot edit, add, delete keys)
obj.age = 26;
// acess the key for, object 
console.log(obj.name);
console.log(obj['name']);
console.log(obj['age']);


// Summary Table
// | Topic                | Explanation                                                |
// | -------------------- | ---------------------------------------------------------- |
// | `Object`             | Collection of key-value pairs                              |
// | `Object.freeze(obj)` | Makes the object immutable (cannot edit, add, delete keys) |
// | Access value         | `obj.key` or `obj['key']`                                  |
// | Change value         | `obj.key = value` (only works if not frozen)               |
// | Add new key          | `obj.newKey = value` (only if not frozen)                  |


