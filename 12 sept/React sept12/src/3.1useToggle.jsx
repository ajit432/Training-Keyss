import { useState } from "react";

export function useToggel(defaultVal){
    let [value , setvalue] = useState(defaultVal)


    function toggleValue(val){
        if(typeof val != "boolean"){
            setvalue(!value)
        }else{
            setvalue(val)
        }
    }
 return[value,toggleValue]
}