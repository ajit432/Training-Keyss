import { useState } from "react"
import { CounterComponent } from "./1.1CounterComponent"

export function Counter(){

    let [count , setcount] = useState(0)
    let [data, setdata]= useState(0)

    return(
        <div>
            <h1> Handle Props Side Effect with useEffect in component</h1>
            <button onClick={()=>setcount(count+1)}>Count {count}</button>
            <button onClick={()=>setdata(data+1)}>Data {data}</button>
            <CounterComponent counterval ={count} dataValue={data}  />
        </div>
    )
}