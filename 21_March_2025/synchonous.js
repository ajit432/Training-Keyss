console.log("one");
console.log("Two");
console.log("THree");

setTimeout(()=>{
    console.log("Take Time To Execute The Instructions Four");
},6000)

console.log("five");


const helo =()=>{
    console.log('Hello');  
}
setInterval(helo,3000)