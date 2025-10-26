import { createElement } from "react";

export function Withoutjsx (){
    return(
        createElement("div",{id:"rootdiv1"},"This is the Withou use the jsx")
    )
}

 

export function Withoutjsx2 (){
    return(
         <div className="rootOther2">This is the another type of the declare the Withoutjsx</div>
    )
}

export function Withoutjsx3 (){
    return(
         createElement("div",{id:"rootanother3"}, createElement("h1",{id:"h1tag"},"This is the Heading tag"))
    )
}