import { useState } from "react";
import { MethosOfHookLifeCycle } from "./2.1hookLifeCucleComponent";

export function HookforLifeCycle(){

    let [count , setCount]=useState(0)
    let [display , setdisplay]=useState(true)
    return(
        <div>
            <h1>Use Effect Hook for Life Cycle Methods in React</h1>
            <button onClick={()=>setdisplay(!display)}>Hide Btn</button> <br /><br />
           {
            display ? 
              (
                 <>
              <button onClick={()=>setCount(count+1)}>count {count}</button>
               <MethosOfHookLifeCycle count ={count}  />
                </>
            )
             : null 
           }

           
        </div>
    )
}