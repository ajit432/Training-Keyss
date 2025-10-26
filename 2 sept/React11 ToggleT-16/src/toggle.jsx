import { useState } from "react";

export function ToggleVariable(){
    let [dispaly , setdisplay]= useState(true)
    function toggleName(){
        setdisplay(!dispaly)
        console.log(`1.This is the Variable type ${dispaly}`);
    }

    return(
        <div>
            <h1>This Is the Toggle On The Element </h1> 
            <button onClick={toggleName}>Toggle The Name</button> 
            {
                dispaly ? <h3>The user Name Is : Ajit </h3> : <h3>The user Not Found</h3>
            }
        </div>
    )
}


export function ToggleComponet(){
    let [dispaly , setdisplay]= useState(true)
    function toggleName(){
        setdisplay(!dispaly);
        console.log(`2.This is the ToggleComponet type ${dispaly}`);
    }

    return(
        <div>
            <h1>This Is the Toggle On The React Componet </h1> 
            <button onClick={toggleName}>Toggle The Name</button> 
            {
                dispaly ? <h3>This Is The React Component 😎😎🥳.. </h3> : <h3>React Component Not Found </h3>
            }
        </div>
    )
}