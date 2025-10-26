import { useContext } from "react"
import { SubjectContext } from "./2.ContextFile"

export function SubjectComponent(){
    let subject =useContext(SubjectContext)
    return(
        <div style={{backgroundColor : "gray" , padding: "5px"}}>
            <h1>This Is the SubjectComponent  </h1>
            <h2>Your Selected Subject is : {subject}</h2>
        </div>
    )
}