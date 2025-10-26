import { useState } from "react";
import { ClassComponent } from "./2.1Class";
import { SubjectContext } from "./2.ContextFile";

export function ReactContextParentCoponent(){

    let [subject , setSubject] = useState("")
    return(
    
        <div style={{backgroundColor : "yellow" , padding: "5px"}}>

            <SubjectContext.Provider value={subject}>
                <h1>This Is the React Context Parent Coponent : Collage  </h1>
                <select value={subject} onChange={(e)=>setSubject(e.target.value)}>
                    <option value="">Select </option>
                    <option value="Math">Math</option>
                    <option value="Phy">Phy</option>
                    <option value="Chem">Chem</option>
                    <option value="GeoPolitics">GeoPolitics</option>
                </select> <br /> <br />
                <ClassComponent/>
            </SubjectContext.Provider>
            
        </div>
    )
}