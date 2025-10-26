import { useEffect } from "react";

export function CounterComponent({counterval, dataValue}){

    function handelcounter(){
        console.log("This Is the Counter Helper", counterval );
    }
    // handelcounter()
    useEffect(()=>{
        handelcounter()
    },[counterval])


    function handeldata(){
        console.log("This Is the Data Helper",  dataValue );
    }
    // handeldata()
    useEffect(()=>{
        handeldata()
    },[dataValue])



    return(
        <div> 
            <h1>This is the counter Compnent</h1>
            <h2>The Counter Value {counterval}</h2>
            <h2>The Data Value {dataValue} </h2>

        </div>
    )
}