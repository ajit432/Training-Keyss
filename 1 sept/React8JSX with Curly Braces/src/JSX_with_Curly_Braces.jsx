export function Task1() {

    function fruit(){
        return "Apple";
    }
//   let name  ;
  const name = "Ajit";      
  let x = 10;
  let y = 20;
  return (
    <div>  
        <h1>ternnary operator</h1>
      <h1>The sum of the x+y {x + y}</h1>
      {/* Conditional Rendering in JSX ? ternnary operator */}
      <h2>{name ? `Welcome to ${name}` : "User not Found"}</h2> 
      <h3>My Fav Fruit is the {fruit()}</h3>
    </div>
  );
}

export function Operation (){
    function Task2(a,b,op){
    if (op === "+"){
        return a+b;
    }else if (op === "-") {
        return a-b;
    } else if(op === "*") {
        return a*b;
    }else{
        return a/b;
    }
}
  return (
    <div>
        <h1>Operation</h1>
        <h1>Operation - {Task2(20, 10, "-")}</h1>
        <h1>Operation + {Task2(20, 10, "+")}</h1>
        <h1>Operation / {Task2(20, 10, "")}</h1>
    </div>
  );
}

export function Userobj(){
    let userobj = {
        name : "Ajit",
        age : 22,
        email : "Ajit@test.com"
    }

    return (
        <div>
            <h1>Userobj</h1>
            <h1>The user name {userobj.name}</h1>
            <h1>The user age {userobj.age}</h1>
            <h1>The user email {userobj.email}</h1>
        </div>
    )
}

export function Userarry(){
    let userarry = ['ajit', 'rasmi', 'Krish']

    return (
        <div>
            <h1>Userarry</h1>
            <h1>The 1st user name {userarry[0]}</h1> 
            <h1>The 2nd user name {userarry[1]}</h1> 
            <h1>The 3rd user name {userarry[2]}</h1> 
        </div>
    )
}


export function HtmlTagAttr(){ 
    let path = "https://imgs.search.brave.com/goN9kGycthrZsejbGSmN6r72gv_87w1yvQdUN8s09ek/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9mYXN0/bHkuY29kaW5nYWwu/Y29tL2ltYWdlcy9o/b21lL2NvdXJzZXMv/Y2FyZC92My9pb2kt/YWxnb3JpdGhtcy5q/cGc_d2lkdGg9NTMw"
    return (
        <div>
             <h1>The Image </h1>
             <img src={path} alt="Coding" />
        </div>
    )
}