import { useState } from "react"

export function Skills (){

    let [skills , setSkills] = useState([])

    function HandelCheckbox(ev){
        console.log(ev.target.value, ev.target.checked);
        if(ev.target.checked){
            setSkills([...skills , ev.target.value])
        }else{
            setSkills([...skills.filter((item)=>item!==ev.target.value)])
        }
        
    }
    return(
        <div> 
            <h2>Select Your Skills.</h2>

            <input type="checkbox"  id="python" value="PYTHON" onChange={HandelCheckbox} />
            <label htmlFor="python">Python</label>
            <br /><br />

            <input type="checkbox"  id="node" value="node" onChange={HandelCheckbox} />
            <label htmlFor="node">node</label>
            <br /><br />

            <input type="checkbox"  id="Flutter" value="Flutter" onChange={HandelCheckbox} />
            <label htmlFor="Flutter">Flutter</label>
            <br /><br />

            <input type="checkbox"  id="Rest Api" value="Rest Api" onChange={HandelCheckbox} />
            <label htmlFor="Rest Api">Rest Api</label>
            <br /><br />

            <h3>Your Selected Skills are : {skills.toString()}</h3>

        </div>
    )
}