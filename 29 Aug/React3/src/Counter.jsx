import { useState } from "react";

function Counter (){
    const [counter , setCounter] = useState(0)
    return ( 
    <div>
    <h2>The Counter Value : {counter}</h2>
    <button onClick={()=> setCounter(counter+1)} >Increase The Counter value </button> <br /><br />
    <button onClick={()=> setCounter(counter-1)}>Decrease The Counter value </button>
    </div> 
    )
}

export default Counter 