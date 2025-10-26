import { useState } from "react";

export function State1(){
    const [fruits , setFruits] = useState("Banana")

    function ChangeFruits(){
        setFruits("Apple")
    } 
   return(
    <div>
         <h1>Your Fruits name is :{fruits}</h1>
         <button onClick={ChangeFruits}>Click For Change Fruits</button>
    </div>
   )  
}


export function Counter(){
    let x = 0;
    let y= 100;

    let [count , setCount] = useState(x)
    let [Rcount , setRCount] = useState(y)
    const increase =()=>{
        setCount(count + 1);
    }
    const Rincrease =()=>{
        setRCount(Rcount - 1);
    }


    return(
        <div>
            <h1>This Is The Conter Section </h1>
            <h1>The Count Value Is : {count}</h1>
            <button onClick={increase}>Incrase The Count</button><br /><br />
            <h1>The Reverse Count Value Is : {Rcount}</h1>
            <button onClick={Rincrease}>Decrease The Count</button><br /><br />
        </div>
    )

}