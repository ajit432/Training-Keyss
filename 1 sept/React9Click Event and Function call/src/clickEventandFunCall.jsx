export function ClickFun(){
    function Hello(){
        return alert("Welcome")
    }

    return(
        <div>
            <h1>Use onClick in React JSX</h1>
            <button onClick={Hello}>Greet</button>
        </div>
    )
}

export function ClickFun2(){
   const Lang = ()=>{
    alert("Python.......")
   }

    return(
        <div>
            <h1>Using Arrow Functions in JSX</h1>
            <button onClick={Lang}>Code</button>
        </div>
    )
}


export function ClickFun3(){
   const fruits  = (name)=>{
    alert(name)
   } 
    return(
        <div>
            <h1>Passing Parameters to Functions in JSX</h1>
            <button onClick={()=>fruits("Apple....") }>Apple</button> <br /><br />
            <button onClick={()=>fruits("Mango....")}>Mango</button><br /><br />
            <button onClick={()=>fruits("Banana")}>Banana</button><br /><br />
        </div>
    )
}



//  "dependencies": {
//     "react": "^19.1.1",   "^19-major release .1 - minnor realse .1- patch (small small bug fix )"
//     "react-dom": "^19.1.1"
//   },