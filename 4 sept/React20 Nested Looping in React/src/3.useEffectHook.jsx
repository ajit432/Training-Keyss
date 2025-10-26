import { useEffect, useState } from "react"

export function UseEffectHook(){

    let [count, setcount] = useState(0)
    let [data, setdata] = useState(0)

    // Greet()
    useEffect(()=>{
        Greet()
    },)
    function Greet(){
        console.log("Helooo It Calls Only Onces",count, data);         
    }    

    useEffect(()=>{
        counterGreet()
    },[count])

    function counterGreet(){
        console.log("This for Counter", count);
    }
    
    function dataGreet(){
        console.log("This for Data", data);
    }
    useEffect(()=>{
        dataGreet()
    },[data])

    return(
        <div>
            <h1><b>useEffect Hook in React.js </b></h1>

            <button onClick={()=>setcount(count+1) }>Counter {count}</button><br /><br />
            <button onClick={()=>setdata(data+1)}>Data {data}</button><br /><br />

        </div>
    )
}