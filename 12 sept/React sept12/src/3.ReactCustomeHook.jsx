import { useToggel } from "./3.1useToggle"

export function ReactCustomeHook(){
    let [value , toggleValue] = useToggel(true)
    let [data , datatoggleValue] = useToggel(true)
    return(
        <>
        <button onClick={toggleValue}>Toggle Heading</button>
        <button onClick={()=>toggleValue(false)}>Hide Heading </button>
        <button onClick={()=>toggleValue(true)}>Show Heading</button>
        {
            value ? <h1>React Custome Hook 1 </h1> : null
        }
        <hr />

        <button onClick={datatoggleValue}>Toggle Heading</button>
        <button onClick={()=>datatoggleValue(false)}>Hide Heading </button>
        <button onClick={()=>datatoggleValue(true)}>Show Heading</button>
        {
            data ? <h1>React Custome Hook 2 </h1> : null
        }

        </>
    )
}