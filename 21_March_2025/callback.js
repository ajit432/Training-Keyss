function add(a,b){
    console.log(a+b);    
}
function sub(a,b){
    console.log(a-b);    
}
function mul(a,b){
    console.log(a*b);    
}


function calculator(a,b,operation){
    operation(a,b);
}

calculator(1,3,add);
calculator(1,3,sub);
calculator(1,3,mul);