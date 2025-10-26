document.writeln("LOOPS")
console.log("LOOPS");


for(var i = 1; i<10; i++){
     console.log(i);  
}
console.log(" 1.For LOOP");
console.log('------------------------------------------------------------------');

var j =11
while(j<20){
    console.log(j);
    j++;    
}
console.log("2.While LOOP");
console.log('------------------------------------------------------------------');



var k =21
do {
    console.log(k);
    k++;    
}while(k<30)
console.log("3.Do while loop");
console.log('------------------------------------------------------------------');


let fruits = ['apple', 'banana', 'orange'];
for(var a of fruits ){
    console.log(a);
    
}
console.log("4.FOR of LOOP");
console.log('------------------------------------------------------------------');



var Car={
    car_name :"Safari",
    brand : "Tata",
    year : 2020
}

for (var l in Car){
    console.log(Car[l]);  
    // console.log(l);  
}
console.log(' *************');
for (var l in Car){
    // console.log(Car[l]);  
    console.log(l);  
}
console.log("5.for in loop");

console.log('------------------------------------------------------------------');


